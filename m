From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Kdepim 16.08
Date: Sun, 20 Nov 2016 11:30:59 +0000
Message-ID: <20531.c261772644@nixpkgs.nixlore.dev>
In-Reply-To: <20531@nixpkgs.nixlore.dev>
References: <20531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20531#issuecomment-261772644
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Conceptual patch for `src/core/web_engine_library_info.cpp`:

```
static QString potentialResourcesPath = QLibraryInfo::location(QLibraryInfo::DataPath) % QLatin1String("/resources");
->
static QString potentialResourcesPath = QLatin1String("$out/resources");

static QString processPath;
->
static QString processPath = QLatin1String("$out/libexec/QtWebEngineProcess");

static QString potentialLocalesPath = QLibraryInfo::location(QLibraryInfo::TranslationsPath) % QDir::separator() % QLatin1String("qtwebengine_locales");
->
static QString potentialLocalesPath = QLatin1String("$out/translations/qtwebengine_locales");
```
