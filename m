From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] presage: reinit at 2.1.0
Date: Mon, 14 Dec 2026 21:29:01 +0000
Message-ID: <602501.patch.ac4bb54200dc@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/ac4bb54200dcd551d611d568cbaac492098757c0
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214212901.T1au4psf4OVmSCJaAThXsk_kFPe15RLTFP7vItAEoFs@z>

Reintroduce presage in nixpkgs. The new package uses a forked maintained
by the SailfishOS keyboard team.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 .../0001-Drop-hardcoded-default-profile.patch | 332 ++++++++++++++++++
 .../presage/0002-Make-hunspell-optional.patch | 103 ++++++
 .../pr/presage/drop-hunspell-xml-config.patch |  27 ++
 pkgs/by-name/pr/presage/package.nix           |  98 ++++++
 pkgs/top-level/aliases.nix                    |   1 -
 5 files changed, 560 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/pr/presage/0001-Drop-hardcoded-default-profile.patch
 create mode 100644 pkgs/by-name/pr/presage/0002-Make-hunspell-optional.patch
 create mode 100644 pkgs/by-name/pr/presage/drop-hunspell-xml-config.patch
 create mode 100644 pkgs/by-name/pr/presage/package.nix

diff --git a/pkgs/by-name/pr/presage/0001-Drop-hardcoded-default-profile.patch b/pkgs/by-name/pr/presage/0001-Drop-hardcoded-default-profile.patch
new file mode 100644
index 000000000000..85e2b654332e
--- /dev/null
+++ b/pkgs/by-name/pr/presage/0001-Drop-hardcoded-default-profile.patch
@@ -0,0 +1,332 @@
+From 19f9e04c8a1e9f5bc9de7e9062fc590ed15cbab7 Mon Sep 17 00:00:00 2001
+From: David Wronek <david.wronek@mainlining.org>
+Date: Mon, 21 Dec 2026 09:20:23 +0100
+Subject: [PATCH 1/2] Drop hardcoded default profile
+
+DefaultProfile seems to be unused and loading the default profile has
+been dropped in commit
+`09beb1e Removed loading the hardcoded profile`
+
+Dropping defaultProfile.cpp helps reduce the closure size when building
+presage with nix.
+
+Signed-off-by: David Wronek <david.wronek@mainlining.org>
+---
+ src/lib/core/Makefile.am        |   2 -
+ src/lib/core/defaultProfile.cpp | 178 --------------------------------
+ src/lib/core/defaultProfile.h   |  56 ----------
+ src/lib/core/profileManager.cpp |   7 +-
+ src/lib/core/profileManager.h   |   2 +-
+ 5 files changed, 5 insertions(+), 240 deletions(-)
+ delete mode 100644 src/lib/core/defaultProfile.cpp
+ delete mode 100644 src/lib/core/defaultProfile.h
+
+diff --git a/src/lib/core/Makefile.am b/src/lib/core/Makefile.am
+index b1b6c4b..e7e203d 100644
+--- a/src/lib/core/Makefile.am
++++ b/src/lib/core/Makefile.am
+@@ -60,8 +60,6 @@ libcore_la_SOURCES =	\
+ 	configuration.h \
+ 	profile.cpp \
+ 	profile.h \
+-	defaultProfile.cpp \
+-	defaultProfile.h \
+ 	profileManager.cpp \
+ 	profileManager.h \
+ 	logger.cpp \
+diff --git a/src/lib/core/defaultProfile.cpp b/src/lib/core/defaultProfile.cpp
+deleted file mode 100644
+index 0cd7061..0000000
+--- a/src/lib/core/defaultProfile.cpp
++++ /dev/null
+@@ -1,178 +0,0 @@
+-
+-/******************************************************
+- *  Presage, an extensible predictive text entry system
+- *  ---------------------------------------------------
+- *
+- *  Copyright (C) 2008  Matteo Vescovi <matteo.vescovi@yahoo.co.uk>
+-
+-    This program is free software; you can redistribute it and/or modify
+-    it under the terms of the GNU General Public License as published by
+-    the Free Software Foundation; either version 2 of the License, or
+-    (at your option) any later version.
+-
+-    This program is distributed in the hope that it will be useful,
+-    but WITHOUT ANY WARRANTY; without even the implied warranty of
+-    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+-    GNU General Public License for more details.
+-
+-    You should have received a copy of the GNU General Public License along
+-    with this program; if not, write to the Free Software Foundation, Inc.,
+-    51 Franklin Street, Fifth Floor, Boston, MA 02110-1301 USA.
+-                                                                             *
+-                                                                **********(*)*/
+-
+-
+-#include "defaultProfile.h"
+-
+-#include "dirs.h"
+-
+-#include <sstream>
+-
+-const char*        DefaultProfile::DEFAULT_PROFILE_FILENAME            = "presage.xml";
+-
+-DefaultProfile::DefaultProfile (const std::string& filename)
+-  : Profile (filename)
+-{
+-    build_xml_document (filename);
+-}
+-
+-DefaultProfile::~DefaultProfile()
+-{
+-    // complete
+-}
+-
+-void DefaultProfile::build_xml_document (const std::string& filename)
+-{
+-    const char* xml =
+-"<?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"no\" ?>"
+-"<Presage>"
+-"    <PredictorRegistry>"
+-"        <LOGGER>ERROR</LOGGER>"
+-"        <!-- PREDICTORS"
+-"          Space separated list of predictors to use to generate predictions"
+-"        -->"
+-"        <PREDICTORS>DefaultAbbreviationExpansionPredictor DefaultSmoothedNgramPredictor UserSmoothedNgramPredictor DefaultRecencyPredictor</PREDICTORS>"
+-"    </PredictorRegistry>"
+-"    <ContextTracker>"
+-"        <LOGGER>ERROR</LOGGER>"
+-"        <!-- SLIDING_WINDOW_SIZE"
+-"          Size of buffer used by context tracker to detect context changes"
+-"        -->"
+-"        <SLIDING_WINDOW_SIZE>80</SLIDING_WINDOW_SIZE>"
+-"        <!-- LOWERCASE_MODE"
+-"          Instruct context tracker to track text as lowercase"
+-"        -->"
+-"         <LOWERCASE_MODE>yes</LOWERCASE_MODE>"
+-"    </ContextTracker>"
+-"    <Selector>"
+-"        <LOGGER>ERROR</LOGGER>"
+-"        <!-- SUGGESTIONS"
+-"          Controls how many suggestions are returned in each prediction."
+-"        -->"
+-"        <SUGGESTIONS>6</SUGGESTIONS>"
+-"        <!-- REPEAT_SUGGESTIONS"
+-"          Allow the same suggestion to be offered in subsequent"
+-"          predictions, even if no context change has been detected."
+-"        -->"
+-"        <REPEAT_SUGGESTIONS>no</REPEAT_SUGGESTIONS>"
+-"        <!-- GREEDY_SUGGESTION_THRESHOLD"
+-"          Select only tokens whose completion length is greater than"
+-"          the specified greedy suggestion threshold."
+-"          i.e. If this option is set to 2 and the current prefix is"
+-"               \"cu\", then the word \"cub\" will not offered as a"
+-"               suggestion, because the completion's length is only one"
+-"               character long. Tokens \"curb\" or \"cube\" or \"cubicle\" or"
+-"               \"cucumber\" will however be offered, because these"
+-"               words' completions are at least 2 characters long."
+-"        -->"
+-"        <GREEDY_SUGGESTION_THRESHOLD>0</GREEDY_SUGGESTION_THRESHOLD>"
+-"    </Selector>"
+-"    <PredictorActivator>"
+-"        <LOGGER>ERROR</LOGGER>"
+-"        <!-- PREDICT_TIME"
+-"          Maximum time allowed for predictors to return their prediction."
+-"        -->"
+-"        <PREDICT_TIME>1000</PREDICT_TIME>"
+-"        <!-- MAX_PARTIAL_PREDICTION_SIZE"
+-"          Desired size of each prediction prior to combination phase."
+-"        -->"
+-"        <MAX_PARTIAL_PREDICTION_SIZE>60</MAX_PARTIAL_PREDICTION_SIZE>"
+-"        <!-- COMBINATION_POLICY"
+-"          policy used by predictor to combine predictions returned"
+-"          by the active predictors into one prediction."
+-"        -->"
+-"        <COMBINATION_POLICY>Meritocracy</COMBINATION_POLICY>"
+-"    </PredictorActivator>"
+-"    <ProfileManager>"
+-"        <LOGGER>ERROR</LOGGER>"
+-"        <!-- AUTOPERSIST"
+-"             Automatically saves configuration to active profile."
+-"          -->"
+-"        <AUTOPERSIST>false</AUTOPERSIST>"
+-"    </ProfileManager>"
+-"    <Predictors>"
+-"        <DefaultSmoothedNgramPredictor>"
+-"            <PREDICTOR>SmoothedNgramPredictor</PREDICTOR>"
+-"            <LOGGER>ERROR</LOGGER>"
+-"            <DBFILENAME>" pkgdatadir "/database_en.db</DBFILENAME>"
+-"            <!-- $delta_0, $delta_1, ..., $delta_{n-1} -->"
+-"            <DELTAS>0.01 0.1 0.89</DELTAS>"
+-"            <COUNT_THRESHOLD>0</COUNT_THRESHOLD>"
+-"            <LEARN>false</LEARN>"
+-"            <DatabaseConnector>"
+-"                <LOGGER>ERROR</LOGGER>"
+-"            </DatabaseConnector>"
+-"        </DefaultSmoothedNgramPredictor>"
+-"        <UserSmoothedNgramPredictor>"
+-"            <PREDICTOR>SmoothedNgramPredictor</PREDICTOR>"
+-"            <LOGGER>ERROR</LOGGER>"
+-"            <!-- ${HOME} is special. It expands to:"
+-"                  - $HOME on Unix"
+-"                  - %USERPROFILE% on Windows"
+-"              -->"
+-"            <DBFILENAME>${HOME}/.presage/lm.db</DBFILENAME>"
+-"            <!-- delta_0, delta_1, ..., delta_{n-1} -->"
+-"            <DELTAS>0.01 0.1 0.89</DELTAS>"
+-"            <COUNT_THRESHOLD>0</COUNT_THRESHOLD>"
+-"            <LEARN>true</LEARN>"
+-"            <DatabaseConnector>"
+-"                <LOGGER>ERROR</LOGGER>"
+-"            </DatabaseConnector>"
+-"        </UserSmoothedNgramPredictor>"
+-"        <DefaultRecencyPredictor>"
+-"            <PREDICTOR>RecencyPredictor</PREDICTOR>"
+-"            <LOGGER>ERROR</LOGGER>"
+-"            <LAMBDA>1</LAMBDA>"
+-"            <N_0>1</N_0>"
+-"            <CUTOFF_THRESHOLD>20</CUTOFF_THRESHOLD>"
+-"        </DefaultRecencyPredictor>"
+-"        <DefaultDictionaryPredictor>"
+-"            <PREDICTOR>DictionaryPredictor</PREDICTOR>"
+-"            <DICTIONARY>/usr/share/dict/words</DICTIONARY>"
+-"            <!-- fixed probability assigned to prediction -->"
+-"            <PROBABILITY>0.000001</PROBABILITY>"
+-"        </DefaultDictionaryPredictor>"
+-"       <DefaultAbbreviationExpansionPredictor>"
+-"            <PREDICTOR>AbbreviationExpansionPredictor</PREDICTOR>"
+-"            <LOGGER>ERROR</LOGGER>"
+-"            <ABBREVIATIONS>" pkgdatadir "/abbreviations_en.txt</ABBREVIATIONS>"
+-"       </DefaultAbbreviationExpansionPredictor>"
+-"       <DefaultDejavuPredictor>"
+-"            <PREDICTOR>DejavuPredictor</PREDICTOR>"
+-"            <LOGGER>ERROR</LOGGER>"
+-"            <MEMORY>" pkgdatadir "/dejavu_memory_en.txt</MEMORY>"
+-"            <TRIGGER>3</TRIGGER>"
+-"       </DefaultDejavuPredictor>"
+-"        <DefaultARPAPredictor>"
+-"            <PREDICTOR>ARPAPredictor</PREDICTOR>"
+-"            <LOGGER>ERROR</LOGGER>"
+-"            <ARPAFILENAME>" pkgdatadir "/arpa_en.arpa</ARPAFILENAME>"
+-"            <VOCABFILENAME>" pkgdatadir "/arpa_en.vocab</VOCABFILENAME>"
+-"            <TIMEOUT>100</TIMEOUT>"
+-"        </DefaultARPAPredictor>"
+-"    </Predictors>"
+-"</Presage>";
+-
+-  xmlProfileDoc->Parse (xml);
+-
+-}
+diff --git a/src/lib/core/defaultProfile.h b/src/lib/core/defaultProfile.h
+deleted file mode 100644
+index ecbaba4..0000000
+--- a/src/lib/core/defaultProfile.h
++++ /dev/null
+@@ -1,56 +0,0 @@
+-
+-/******************************************************
+- *  Presage, an extensible predictive text entry system
+- *  ---------------------------------------------------
+- *
+- *  Copyright (C) 2008  Matteo Vescovi <matteo.vescovi@yahoo.co.uk>
+-
+-    This program is free software; you can redistribute it and/or modify
+-    it under the terms of the GNU General Public License as published by
+-    the Free Software Foundation; either version 2 of the License, or
+-    (at your option) any later version.
+-
+-    This program is distributed in the hope that it will be useful,
+-    but WITHOUT ANY WARRANTY; without even the implied warranty of
+-    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+-    GNU General Public License for more details.
+-
+-    You should have received a copy of the GNU General Public License along
+-    with this program; if not, write to the Free Software Foundation, Inc.,
+-    51 Franklin Street, Fifth Floor, Boston, MA 02110-1301 USA.
+-                                                                             *
+-                                                                **********(*)*/
+-
+-
+-#ifndef PRESAGE_DEFAULTPROFILE
+-#define PRESAGE_DEFAULTPROFILE
+-
+-#include "profile.h"
+-
+-/** Default profile.
+- *
+- */
+-class DefaultProfile : public Profile {
+-public:
+-    /** Profile constructor.
+-     *
+-     * \param filename where profile is saved to
+-     */
+-    DefaultProfile(const std::string& filename);
+-
+-    /** Profile destructor.
+-     *
+-     * Destructor deallocates the Configuration object passed in costructor.
+-     *
+-     */
+-    ~DefaultProfile();
+-
+-    static const char*        DEFAULT_PROFILE_FILENAME;
+-
+-private:
+-
+-    void build_xml_document (const std::string&);
+-
+-};
+-
+-#endif // PRESAGE_DEFAULTPROFILE
+diff --git a/src/lib/core/profileManager.cpp b/src/lib/core/profileManager.cpp
+index 5e08ffe..ca053c6 100644
+--- a/src/lib/core/profileManager.cpp
++++ b/src/lib/core/profileManager.cpp
+@@ -46,6 +46,7 @@
+ 
+ const char* ProfileManager::LOGGER = "Presage.ProfileManager.LOGGER";
+ const char* ProfileManager::AUTOPERSIST = "Presage.ProfileManager.AUTOPERSIST";
++const char* ProfileManager::DEFAULT_PROFILE_FILENAME = "presage.xml";
+ 
+ /** Constructor.
+  *
+@@ -114,11 +115,11 @@ void ProfileManager::init_profiles (const std::string& profilename)
+ {
+     std::list<std::string> profiles;
+     // system etc directory
+-    profiles.push_back (get_system_etc_dir() + '/' + DefaultProfile::DEFAULT_PROFILE_FILENAME);
++    profiles.push_back (get_system_etc_dir() + '/' + ProfileManager::DEFAULT_PROFILE_FILENAME);
+     // installation config directory
+-    profiles.push_back (static_cast<std::string>(sysconfdir) + '/' + DefaultProfile::DEFAULT_PROFILE_FILENAME);
++    profiles.push_back (static_cast<std::string>(sysconfdir) + '/' + ProfileManager::DEFAULT_PROFILE_FILENAME);
+     // home dir dotfile
+-    profiles.push_back (get_user_home_dir() + "/.presage/" + DefaultProfile::DEFAULT_PROFILE_FILENAME);
++    profiles.push_back (get_user_home_dir() + "/.presage/" + ProfileManager::DEFAULT_PROFILE_FILENAME);
+     // user specified profile (if any)
+     if (! profilename.empty()) {
+         profiles.push_back(profilename);
+diff --git a/src/lib/core/profileManager.h b/src/lib/core/profileManager.h
+index 8ae5e9f..ddeba11 100644
+--- a/src/lib/core/profileManager.h
++++ b/src/lib/core/profileManager.h
+@@ -26,7 +26,6 @@
+ #define PRESAGE_PROFILEMANAGER
+ 
+ #include "profile.h"
+-#include "defaultProfile.h"
+ #include "combiner.h"
+ #include "logger.h"
+ #include "dispatcher.h"
+@@ -61,6 +60,7 @@ public:
+     
+     static const char* LOGGER;
+     static const char* AUTOPERSIST;
++    static const char* DEFAULT_PROFILE_FILENAME;
+ 
+ private:
+     void init_profiles (const std::string& profilename);
+-- 
+2.56.1
+
diff --git a/pkgs/by-name/pr/presage/0002-Make-hunspell-optional.patch b/pkgs/by-name/pr/presage/0002-Make-hunspell-optional.patch
new file mode 100644
index 000000000000..d2c7c3de7a67
--- /dev/null
+++ b/pkgs/by-name/pr/presage/0002-Make-hunspell-optional.patch
@@ -0,0 +1,103 @@
+From 71d9c69b67feca203888dbbbc7de773dcf541a9e Mon Sep 17 00:00:00 2001
+From: David Wronek <david.wronek@mainlining.org>
+Date: Tue, 22 Dec 2026 00:08:51 +0100
+Subject: [PATCH 2/2] Make hunspell optional
+
+Allow hunspell to be disabled using --disable-hunspell. phosh-osk-stevia
+already supports hunspell directly so there is little use for the
+hunspell predictor in presage.
+
+Signed-off-by: David Wronek <david.wronek@mainlining.org>
+---
+ configure.ac                       | 15 ++++++++++++++-
+ src/lib/core/predictorRegistry.cpp |  4 ++++
+ src/lib/predictors/Makefile.am     |  6 +++++-
+ 3 files changed, 23 insertions(+), 2 deletions(-)
+
+diff --git a/configure.ac b/configure.ac
+index 397eb5f..dc95c4d 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -226,7 +226,19 @@ AM_CONDITIONAL([USE_MARISA], [test "x$use_marisa" = "xyes"])
+ dnl ==================
+ dnl Checks for HUNSPELL
+ dnl ==================
+-PKG_CHECK_MODULES([HUNSPELL], [hunspell >= 1.5.1])
++AC_ARG_ENABLE([hunspell],
++        AS_HELP_STRING([--disable-hunspell],[disable use of hunspell (default: enabled)]),
++        [enable_hunspell=$enableval],
++        [enable_hunspell=yes])
++if test "x$enable_hunspell" = "xyes"
++then
++    use_hunspell=yes
++    AC_DEFINE([USE_HUNSPELL], [1], [Define to 1 if you want to use hunspell])
++    PKG_CHECK_MODULES([HUNSPELL], [hunspell >= 1.5.1])
++else
++    use_hunspell=no
++fi
++AM_CONDITIONAL([USE_HUNSPELL], [test "x$use_hunspell" = "xyes"])
+ 
+ 
+ dnl ==================
+@@ -656,6 +668,7 @@ AC_MSG_RESULT([
+ 
+     Smoothed n-gram with SQLite:. ${use_sqlite}
+     Smoothed n-gram with MARISA:. ${use_marisa}
++    Hunspell: ................... ${use_hunspell}
+     Recency promotion: .......... yes
+     Abbreviation expansion: ..... yes
+     Dictionary: ................. yes
+diff --git a/src/lib/core/predictorRegistry.cpp b/src/lib/core/predictorRegistry.cpp
+index 4beb2ca..b2a821f 100644
+--- a/src/lib/core/predictorRegistry.cpp
++++ b/src/lib/core/predictorRegistry.cpp
+@@ -34,7 +34,9 @@
+ #include "predictors/abbreviationExpansionPredictor.h"
+ #include "predictors/dummyPredictor.h"
+ #include "predictors/dictionaryPredictor.h"
++#ifdef USE_HUNSPELL
+ #include "predictors/hunspellPredictor.h"
++#endif
+ #include "predictors/recencyPredictor.h"
+ #include "predictors/dejavuPredictor.h"
+ 
+@@ -162,10 +164,12 @@ void PredictorRegistry::addPredictor(const std::string& predictorName)
+ 	else if (predictor_class == "DictionaryPredictor" )
+ 	{
+             predictor = new DictionaryPredictor(config, contextTracker, name);
++#ifdef USE_HUNSPELL
+         }
+ 	else if (predictor_class == "HunspellPredictor" )
+ 	{
+ 	    predictor = new HunspellPredictor(config, contextTracker, name);
++#endif
+ #ifdef USE_SQLITE
+ 	}
+ 	else if (predictor_class == "SmoothedNgramPredictor") 
+diff --git a/src/lib/predictors/Makefile.am b/src/lib/predictors/Makefile.am
+index 0bd85bc..868013e 100644
+--- a/src/lib/predictors/Makefile.am
++++ b/src/lib/predictors/Makefile.am
+@@ -27,7 +27,6 @@ PREDICTORS = \
+ 	libpredictor.la \
+ 	libDummyPredictor.la \
+ 	libDictionaryPredictor.la \
+-	libHunspellPredictor.la \
+ 	libAbbreviationExpansionPredictor.la \
+ 	libRecencyPredictor.la \
+ 	libDejavuPredictor.la \
+@@ -46,6 +45,11 @@ PREDICTORS += \
+ 	libSmoothedNgramTriePredictor.la
+ endif
+ 
++if USE_HUNSPELL
++PREDICTORS += \
++	libHunspellPredictor.la
++endif
++
+ noinst_LTLIBRARIES = \
+ 	libpredictors.la \
+ 	$(PREDICTORS)
+-- 
+2.56.1
+
diff --git a/pkgs/by-name/pr/presage/drop-hunspell-xml-config.patch b/pkgs/by-name/pr/presage/drop-hunspell-xml-config.patch
new file mode 100644
index 000000000000..9e5d6942ae0f
--- /dev/null
+++ b/pkgs/by-name/pr/presage/drop-hunspell-xml-config.patch
@@ -0,0 +1,27 @@
+diff --git a/packaging/sailfish/presage.xml b/packaging/sailfish/presage.xml
+index 0b772ac..6ce828b 100644
+--- a/packaging/sailfish/presage.xml
++++ b/packaging/sailfish/presage.xml
+@@ -5,7 +5,7 @@
+         <!-- PREDICTORS
+ 	     Space separated list of predictors to use to generate predictions
+         -->
+-        <PREDICTORS>DefaultSmoothedNgramTriePredictor UserSmoothedNgramPredictor DefaultHunspellPredictor DefaultRecencyPredictor</PREDICTORS>
++        <PREDICTORS>DefaultSmoothedNgramTriePredictor UserSmoothedNgramPredictor DefaultRecencyPredictor</PREDICTORS>
+     </PredictorRegistry>
+     <ContextTracker>
+         <LOGGER>ERROR</LOGGER>
+@@ -127,13 +127,5 @@
+             <N_0>1</N_0>
+             <CUTOFF_THRESHOLD>20</CUTOFF_THRESHOLD>
+         </DefaultRecencyPredictor>
+-        <DefaultHunspellPredictor>
+-            <PREDICTOR>HunspellPredictor</PREDICTOR>
+-            <LOGGER>ERROR</LOGGER>
+-            <!-- basename of the dictionary and affix files. extensions .dic and .aff will be added, as appropriate -->
+-            <DICTIONARYBASE>/usr/share/hunspell/en_US</DICTIONARYBASE>
+-            <!-- the probability assigned to the first prediction -->
+-            <PROBABILITY>0.000001</PROBABILITY>
+-        </DefaultHunspellPredictor>
+     </Predictors>
+ </Presage>
diff --git a/pkgs/by-name/pr/presage/package.nix b/pkgs/by-name/pr/presage/package.nix
new file mode 100644
index 000000000000..f00f581e0e12
--- /dev/null
+++ b/pkgs/by-name/pr/presage/package.nix
@@ -0,0 +1,98 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  makeWrapper,
+  gitUpdater,
+  hunspell,
+  marisa,
+  pkg-config,
+  python3,
+  sqlite,
+  tinyxml-2,
+  withHunspell ? true,
+}:
+let
+  python = python3.withPackages (p: [
+    p.marisa
+    p.numpy
+  ]);
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "presage";
+  version = "2.1.0";
+
+  src = fetchFromGitHub {
+    owner = "sailfish-keyboard";
+    repo = "presage";
+    tag = finalAttrs.version;
+    hash = "sha256-Cr/HESjAJI3QMFDQWXR/kQMeWN098PmI2aO6pysWrhE=";
+  };
+
+  outputs = [
+    "bin"
+    "data"
+    "dev"
+    "lib"
+    "out"
+  ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs = [
+    marisa
+    sqlite
+    tinyxml-2
+  ]
+  ++ lib.optional withHunspell hunspell;
+
+  patches = [
+    # https://github.com/sailfish-keyboard/presage/pull/50
+    ./0001-Drop-hardcoded-default-profile.patch
+    ./0002-Make-hunspell-optional.patch
+  ]
+  ++ lib.optional (!withHunspell) ./drop-hunspell-xml-config.patch;
+
+  configureFlags = [
+    "--enable-documentation"
+    "--localstatedir=/var"
+  ]
+  ++ lib.optional (!withHunspell) "--disable-hunspell";
+
+  __structuredAttrs = true;
+
+  postInstall = ''
+    # Replace example data with empty database to reduce closure size
+    mkdir -p "$data"
+    mv "$out"/share "$data"
+    cp -f packaging/sailfish/presage.xml "$out"/etc/presage.xml
+    substituteInPlace "$out"/etc/presage.xml --replace-fail \
+      "/usr/share" "$out/share"
+    mkdir -p "$out"/share/presage
+    cp -r packaging/sailfish/database_empty{,.db} "$out"/share/presage
+
+    # Install helpful tools
+    mkdir -p "$bin"/bin
+    cp utils/sqlite2marisa.py "$bin"/bin/.sqlite2marisa-unwrapped
+    makeWrapper ${python.interpreter} "$bin"/bin/sqlite2marisa \
+      --add-flag "$bin"/bin/.sqlite2marisa-unwrapped
+  '';
+
+  passthru = {
+    updateScript = gitUpdater { };
+  };
+
+  meta = {
+    description = "Intelligent predictive text entry system";
+    homepage = "https://github.com/sailfish-keyboard/presage";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5027d4fb4935..a4cd10e598a2 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2367,7 +2367,6 @@ mapAliases {
   prboom-plus = throw "'prboom-plus' has been removed since it is unmaintained upstream."; # Added 2025-09-14
   preload = throw "'preload' has been removed due to lack of usage and being broken since its introduction into nixpkgs"; # Added 2025-11-29
   premid = throw "'premid' has been removed, as it has been archived upstream since July 2024. Consider using the browser extension instead."; # Added 2026-04-04
-  presage = throw "presage has been removed, as it has been unmaintained since 2018"; # Added 2025-06-19
   preserves-nim = throw "'preserves-nim' has been removed due to a hostile upstream moving tags and breaking src FODs"; # Added 2025-09-01
   primusLib = warnAlias "'primusLib' has been renamed to 'primus-lib'" primus-lib; # Added 2026-02-12
   prisma = prisma_7; # Added 2025-12-19
