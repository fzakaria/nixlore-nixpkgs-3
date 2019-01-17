From: "Lucas Adam Michael Paul" <lucas.paul@yale.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retroshare: 0.6.2 -> 0.6.4
Date: Thu, 17 Jan 2019 21:55:55 +0000
Message-ID: <54213.patch.db12391a6217@nixpkgs.nixlore.dev>
In-Reply-To: <54213@nixpkgs.nixlore.dev>
References: <54213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54213/commits/db12391a6217d10725016e1c3b43b8a0ee79a146
X-GitHub-Login: Reilithion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed build with two patches. One fixes the libupnp update. The other
adds some missing QT include lines.
---
 .../p2p/retroshare/0000-libupnp-fixes.patch   | 229 ++++++++++++++++++
 .../p2p/retroshare/0001-qt-fixes.patch        |  48 ++++
 .../networking/p2p/retroshare/default.nix     |  24 +-
 3 files changed, 289 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/applications/networking/p2p/retroshare/0000-libupnp-fixes.patch
 create mode 100644 pkgs/applications/networking/p2p/retroshare/0001-qt-fixes.patch

diff --git a/pkgs/applications/networking/p2p/retroshare/0000-libupnp-fixes.patch b/pkgs/applications/networking/p2p/retroshare/0000-libupnp-fixes.patch
new file mode 100644
index 000000000000..a74d5752bd0c
--- /dev/null
+++ b/pkgs/applications/networking/p2p/retroshare/0000-libupnp-fixes.patch
@@ -0,0 +1,229 @@
+diff --git a/libretroshare/src/libretroshare.pro b/libretroshare/src/libretroshare.pro
+index c2604fa4a..d4a1c7763 100644
+--- a/libretroshare/src/libretroshare.pro
++++ b/libretroshare/src/libretroshare.pro
+@@ -198,7 +198,6 @@ linux-* {
+ 		# Normal libupnp
+ 	} else {
+ 		# Patched libupnp or new unreleased version
+-		DEFINES *= PATCHED_LIBUPNP
+ 	}
+ 
+ 	PKGCONFIG *= libssl libupnp
+diff --git a/libretroshare/src/upnp/UPnPBase.cpp b/libretroshare/src/upnp/UPnPBase.cpp
+index 42904591d..ab3c175be 100644
+--- a/libretroshare/src/upnp/UPnPBase.cpp
++++ b/libretroshare/src/upnp/UPnPBase.cpp
+@@ -1297,7 +1297,7 @@ bool CUPnPControlPoint::PrivateGetExternalIpAdress()
+ 
+ 
+ // This function is static
+-int CUPnPControlPoint::Callback(Upnp_EventType EventType, void *Event, void * /*Cookie*/)
++int CUPnPControlPoint::Callback(Upnp_EventType EventType, const void *Event, void * /*Cookie*/)
+ {
+ 	std::string msg;
+ 	std::string msg2;
+@@ -1322,10 +1322,12 @@ int CUPnPControlPoint::Callback(Upnp_EventType EventType, void *Event, void * /*
+ #endif
+ 		// UPnP Discovery
+ upnpDiscovery:
+-		struct Upnp_Discovery *d_event = (struct Upnp_Discovery *)Event;
++		const UpnpDiscovery *d_event = (const UpnpDiscovery *)Event;
+ 		IXML_Document *doc = NULL;
+ 		int ret;
+-		if (d_event->ErrCode != UPNP_E_SUCCESS) {
++		const char *location = NULL;
++		int errCode = UpnpDiscovery_get_ErrCode(d_event);
++		if (errCode != UPNP_E_SUCCESS) {
+ #ifdef UPNP_DEBUG
+                         std::cerr << upnpCP->m_upnpLib.GetUPnPErrorMessage(d_event->ErrCode) << "." << std::endl;
+ #endif
+@@ -1335,7 +1337,8 @@ upnpDiscovery:
+ 				d_event->Location << "." << std::endl;
+ #endif
+ 		// Get the XML tree device description in doc
+-		ret = UpnpDownloadXmlDoc(d_event->Location, &doc); 
++		location = UpnpString_get_String(UpnpDiscovery_get_Location(d_event));
++		ret = UpnpDownloadXmlDoc(location, &doc);
+ 		if (ret != UPNP_E_SUCCESS) {
+ #ifdef UPNP_DEBUG
+ 			std::cerr << "CUPnPControlPoint::Callback() UError retrieving device description from " <<
+@@ -1382,7 +1385,7 @@ upnpDiscovery:
+ #endif
+ 				// Add the root device to our list
+ 				upnpCP->AddRootDevice(rootDevice, urlBase,
+-					d_event->Location, d_event->Expires);
++					location, UpnpDiscovery_get_Expires(d_event));
+ #ifdef UPNP_DEBUG
+ 				std::cerr << "CUPnPControlPoint::Callback() UFinishing getting root device desc." << std::endl;
+ #endif
+@@ -1401,25 +1404,27 @@ upnpDiscovery:
+ 
+ 		// Unlock the search timeout mutex
+ 		upnpCP->m_WaitForSearchTimeoutMutex.unlock();
+-		
++
+ 		break;
+ 	}
+ 	case UPNP_DISCOVERY_ADVERTISEMENT_BYEBYE: {
+ 		//fprintf(stderr, "Callback: UPNP_DISCOVERY_ADVERTISEMENT_BYEBYE\n");
+ 		// UPnP Device Removed
+-		struct Upnp_Discovery *dab_event = (struct Upnp_Discovery *)Event;
+-		if (dab_event->ErrCode != UPNP_E_SUCCESS) {
++		const UpnpDiscovery *dab_event = (const UpnpDiscovery *)Event;
++		int errCode = UpnpDiscovery_get_ErrCode(dab_event);
++		if (errCode != UPNP_E_SUCCESS) {
+ #ifdef UPNP_DEBUG
+ 			std::cerr << "CUPnPControlPoint::Callback() Uerror(UPNP_DISCOVERY_ADVERTISEMENT_BYEBYE): " <<
+ 				upnpCP->m_upnpLib.GetUPnPErrorMessage(dab_event->ErrCode) <<
+ 				"." << std::endl;
+ #endif
+ 		}
+-		std::string devType = dab_event->DeviceType;
++		std::string devType = UpnpString_get_String(
++			UpnpDiscovery_get_DeviceID(dab_event));
+ 		// Check for an InternetGatewayDevice and removes it from the list
+ 		std::transform(devType.begin(), devType.end(), devType.begin(), tolower);
+ 		if (stdStringIsEqualCI(devType, upnpCP->m_upnpLib.UPNP_DEVICE_IGW)) {
+-			upnpCP->RemoveRootDevice(dab_event->DeviceId);
++			upnpCP->RemoveRootDevice(devType.c_str());
+ 		}
+ 		break;
+ 	}
+@@ -1428,10 +1433,10 @@ upnpDiscovery:
+ 		fprintf(stderr, "Callback: UPNP_EVENT_RECEIVED\n");
+ #endif
+ 		// Event reveived
+-		struct Upnp_Event *e_event = (struct Upnp_Event *)Event;
+-		const std::string Sid = e_event->Sid;
++		UpnpEvent *e_event = (UpnpEvent *)Event;
++		const std::string Sid = UpnpEvent_get_SID_cstr(e_event);
+ 		// Parses the event
+-		upnpCP->OnEventReceived(Sid, e_event->EventKey, e_event->ChangedVariables);
++		upnpCP->OnEventReceived(Sid, UpnpEvent_get_EventKey(e_event), UpnpEvent_get_ChangedVariables(e_event));
+ 		break;
+ 	}
+ 	case UPNP_EVENT_SUBSCRIBE_COMPLETE:
+@@ -1446,12 +1451,12 @@ upnpDiscovery:
+ 		//fprintf(stderr, "Callback: UPNP_EVENT_RENEWAL_COMPLETE\n");
+ 		msg += "error(UPNP_EVENT_RENEWAL_COMPLETE): ";
+ upnpEventRenewalComplete:
+-		struct Upnp_Event_Subscribe *es_event =
+-			(struct Upnp_Event_Subscribe *)Event;
+-		if (es_event->ErrCode != UPNP_E_SUCCESS) {
++		UpnpEventSubscribe *es_event = (UpnpEventSubscribe *)Event;
++		int errCode = UpnpEventSubscribe_get_ErrCode(es_event);
++		if (errCode != UPNP_E_SUCCESS) {
+ 			msg += "Error in Event Subscribe Callback";
+ 			upnpCP->m_upnpLib.processUPnPErrorMessage(
+-				msg, es_event->ErrCode, NULL, NULL);
++				msg, errCode, NULL, NULL);
+ 		} else {
+ #if 0
+ 			TvCtrlPointHandleSubscribeUpdate(
+@@ -1474,8 +1479,7 @@ upnpEventRenewalComplete:
+ 		msg += "CUPnPControlPoint::Callback() error(UPNP_EVENT_SUBSCRIPTION_EXPIRED): ";
+ 		msg2 += "UPNP_EVENT_SUBSCRIPTION_EXPIRED: ";
+ upnpEventSubscriptionExpired:
+-		struct Upnp_Event_Subscribe *es_event =
+-			(struct Upnp_Event_Subscribe *)Event;
++		UpnpEventSubscribe *es_event = (UpnpEventSubscribe *)Event;
+ 		Upnp_SID newSID;
+ 		int TimeOut = 1801;
+ 		int ret = UpnpSubscribe(
+@@ -1483,20 +1487,20 @@ upnpEventSubscriptionExpired:
+ #ifdef PATCHED_LIBUPNP
+ 			UpnpString_get_String(es_event->PublisherUrl),
+ #else
+-			es_event->PublisherUrl,
++			UpnpString_get_String(UpnpEventSubscribe_get_PublisherUrl(es_event)),
+ #endif
+ 			&TimeOut,
+ 			newSID);
+ 		if (ret != UPNP_E_SUCCESS) {
+ 			msg += "Error Subscribing to EventURL";
+ 			upnpCP->m_upnpLib.processUPnPErrorMessage(
+-				msg, es_event->ErrCode, NULL, NULL);
++				msg, UpnpEventSubscribe_get_ErrCode(es_event), NULL, NULL);
+ 		} else {
+ 			ServiceMap::iterator it =
+ #ifdef PATCHED_LIBUPNP
+ 				upnpCP->m_ServiceMap.find(UpnpString_get_String(es_event->PublisherUrl));
+ #else
+-				upnpCP->m_ServiceMap.find(es_event->PublisherUrl);
++				upnpCP->m_ServiceMap.find(UpnpString_get_String(UpnpEventSubscribe_get_PublisherUrl(es_event)));
+ #endif
+ 			if (it != upnpCP->m_ServiceMap.end()) {
+ 				CUPnPService &service = *(it->second);
+@@ -1506,7 +1510,7 @@ upnpEventSubscriptionExpired:
+ #ifdef PATCHED_LIBUPNP
+ 					UpnpString_get_String(es_event->PublisherUrl) <<
+ #else
+-					es_event->PublisherUrl <<
++					UpnpString_get_String(UpnpEventSubscribe_get_PublisherUrl(es_event)) <<
+ #endif
+ 					"' with SID == '" <<
+ 					newSID << "'." << std::endl;
+@@ -1526,17 +1530,17 @@ upnpEventSubscriptionExpired:
+ 	case UPNP_CONTROL_ACTION_COMPLETE: {
+ 		//fprintf(stderr, "Callback: UPNP_CONTROL_ACTION_COMPLETE\n");
+ 		// This is here if we choose to do this asynchronously
+-		struct Upnp_Action_Complete *a_event =
+-			(struct Upnp_Action_Complete *)Event;
+-		if (a_event->ErrCode != UPNP_E_SUCCESS) {
++		UpnpActionComplete *a_event = (UpnpActionComplete *)Event;
++		int errCode = UpnpActionComplete_get_ErrCode(a_event);
++		if (errCode != UPNP_E_SUCCESS) {
+ 			upnpCP->m_upnpLib.processUPnPErrorMessage(
+ 				"UpnpSendActionAsync",
+-				a_event->ErrCode, NULL,
+-				a_event->ActionResult);
++				errCode, NULL,
++				UpnpActionComplete_get_ActionResult(a_event));
+ 		} else {
+ 			// Check the response document
+ 			upnpCP->m_upnpLib.ProcessActionResponse(
+-				a_event->ActionResult,
++				UpnpActionComplete_get_ActionResult(a_event),
+ 				"<UpnpSendActionAsync>");
+ 		}
+ 		/* No need for any processing here, just print out results.
+@@ -1549,19 +1553,19 @@ upnpEventSubscriptionExpired:
+ 		fprintf(stderr, "CUPnPControlPoint::Callback() Callback: UPNP_CONTROL_GET_VAR_COMPLETE\n");
+ #endif
+ 		msg += "CUPnPControlPoint::Callback() error(UPNP_CONTROL_GET_VAR_COMPLETE): ";
+-		struct Upnp_State_Var_Complete *sv_event =
+-			(struct Upnp_State_Var_Complete *)Event;
+-		if (sv_event->ErrCode != UPNP_E_SUCCESS) {
++		UpnpStateVarComplete *sv_event = (UpnpStateVarComplete *)Event;
++		int errCode = UpnpStateVarComplete_get_ErrCode(sv_event);
++		if (errCode != UPNP_E_SUCCESS) {
+ 			msg += "m_UpnpGetServiceVarStatusAsync";
+ 			upnpCP->m_upnpLib.processUPnPErrorMessage(
+-				msg, sv_event->ErrCode, NULL, NULL);
++				msg, errCode, NULL, NULL);
+ 		} else {
+ 		    //add the variable to the wanservice property map
+-		    (upnpCP->m_WanService->propertyMap)[std::string(sv_event->StateVarName)] = std::string(sv_event->CurrentVal);
++		    (upnpCP->m_WanService->propertyMap)[std::string(UpnpString_get_String(UpnpStateVarComplete_get_StateVarName(sv_event)))] = std::string(UpnpStateVarComplete_get_CurrentVal(sv_event));
+ 		}
+ 		break;
+ 	}
+-	// ignore these cases, since this is not a device 
++	// ignore these cases, since this is not a device
+ 	case UPNP_CONTROL_GET_VAR_REQUEST:
+ 		//fprintf(stderr, "Callback: UPNP_CONTROL_GET_VAR_REQUEST\n");
+ #ifdef UPNP_DEBUG
+diff --git a/libretroshare/src/upnp/UPnPBase.h b/libretroshare/src/upnp/UPnPBase.h
+index 8fed1014b..ec8b5e881 100644
+--- a/libretroshare/src/upnp/UPnPBase.h
++++ b/libretroshare/src/upnp/UPnPBase.h
+@@ -600,7 +600,7 @@ public:
+ 	// Callback function
+ 	static int Callback(
+ 		Upnp_EventType EventType,
+-		void* Event,
++		const void* Event,
+ 		void* Cookie);
+ 	void OnEventReceived(
+ 		const std::string &Sid,
diff --git a/pkgs/applications/networking/p2p/retroshare/0001-qt-fixes.patch b/pkgs/applications/networking/p2p/retroshare/0001-qt-fixes.patch
new file mode 100644
index 000000000000..4a4210ed7521
--- /dev/null
+++ b/pkgs/applications/networking/p2p/retroshare/0001-qt-fixes.patch
@@ -0,0 +1,48 @@
+diff --git a/retroshare-gui/src/gui/Posted/PostedItem.cpp b/retroshare-gui/src/gui/Posted/PostedItem.cpp
+index 7d70b3e15..d9cd9c54b 100644
+--- a/retroshare-gui/src/gui/Posted/PostedItem.cpp
++++ b/retroshare-gui/src/gui/Posted/PostedItem.cpp
+@@ -22,6 +22,7 @@
+  */
+ 
+ #include <QDateTime>
++#include <QStyle>
+ 
+ #include "rshare.h"
+ #include "PostedItem.h"
+diff --git a/retroshare-gui/src/gui/common/RSTabWidget.h b/retroshare-gui/src/gui/common/RSTabWidget.h
+index 674445069..f341b6aec 100644
+--- a/retroshare-gui/src/gui/common/RSTabWidget.h
++++ b/retroshare-gui/src/gui/common/RSTabWidget.h
+@@ -23,6 +23,7 @@
+ #define _RSTABWIDGET_H
+ 
+ #include <QTabWidget>
++#include <QTabBar>
+ 
+ /* Subclassing QTabWidget to get the instance of QTabBar. The base method of QTabWidget is protected. */
+ class RSTabWidget : public QTabWidget
+diff --git a/retroshare-gui/src/gui/feeds/GxsChannelPostItem.cpp b/retroshare-gui/src/gui/feeds/GxsChannelPostItem.cpp
+index d154408b7..f0ffa768b 100644
+--- a/retroshare-gui/src/gui/feeds/GxsChannelPostItem.cpp
++++ b/retroshare-gui/src/gui/feeds/GxsChannelPostItem.cpp
+@@ -23,6 +23,7 @@
+ 
+ #include <QTimer>
+ #include <QFileInfo>
++#include <QStyle>
+ 
+ #include "rshare.h"
+ #include "GxsChannelPostItem.h"
+diff --git a/retroshare-gui/src/gui/feeds/GxsForumMsgItem.cpp b/retroshare-gui/src/gui/feeds/GxsForumMsgItem.cpp
+index 97ac9dd75..230d0af8a 100644
+--- a/retroshare-gui/src/gui/feeds/GxsForumMsgItem.cpp
++++ b/retroshare-gui/src/gui/feeds/GxsForumMsgItem.cpp
+@@ -23,6 +23,7 @@
+ 
+ #include <QTimer>
+ #include <QFileInfo>
++#include <QStyle>
+ 
+ #include "rshare.h"
+ #include "GxsForumMsgItem.h"
diff --git a/pkgs/applications/networking/p2p/retroshare/default.nix b/pkgs/applications/networking/p2p/retroshare/default.nix
index 2d523cc07dd9..37311ffb2e72 100644
--- a/pkgs/applications/networking/p2p/retroshare/default.nix
+++ b/pkgs/applications/networking/p2p/retroshare/default.nix
@@ -4,22 +4,21 @@
 
 stdenv.mkDerivation rec {
   name = "retroshare-${version}";
-  version = "0.6.2";
+  version = "0.6.4";
 
   src = fetchFromGitHub {
     owner = "RetroShare";
     repo = "RetroShare";
     rev = "v${version}";
-    sha256 = "0hly2x87wdvqzzwf3wjzi7092bj8fk4xs6302rkm8gp9bkkmiiw8";
+    sha256 = "14shxjzx3szbqlmil05q3n5pwsfgb42lr82clwkq62zqw7170az1";
+    fetchSubmodules = true;
   };
 
   # NIX_CFLAGS_COMPILE = [ "-I${glib.dev}/include/glib-2.0" "-I${glib.dev}/lib/glib-2.0/include" "-I${libxml2.dev}/include/libxml2" "-I${sqlcipher}/include/sqlcipher" ];
 
-  patchPhase = ''
-    # Fix build error
-    sed -i 's/UpnpString_get_String(es_event->PublisherUrl)/es_event->PublisherUrl/' \
-      libretroshare/src/upnp/UPnPBase.cpp
-  '';
+  patches = [ ./0000-libupnp-fixes.patch
+              ./0001-qt-fixes.patch
+            ];
 
   nativeBuildInputs = [ pkgconfig qmake ];
   buildInputs = [
@@ -36,13 +35,15 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     mkdir -p $out/bin
-    mv $out/RetroShare06-nogui $out/bin/RetroShare-nogui
-    mv $out/RetroShare06 $out/bin/Retroshare
-    ln -s $out/bin/RetroShare-nogui $out/bin/retroshare-nogui
+    mv $out/retroshare-nogui $out/bin/retroshare-nogui
+    mv $out/retroshare $out/bin/retroshare
+    ln -s $out/bin/retroshare-nogui $out/bin/RetroShare-nogui
+    ln -s $out/bin/retroshare $out/bin/RetroShare
 
     # plugins
     mkdir -p $out/share/retroshare
-    mv $out/lib* $out/share/retroshare
+    # No lib is created. Need to build plugins with extra make invocations
+    #mv $out/lib* $out/share/retroshare
 
     # BT DHT bootstrap
     cp libbitdht/src/bitdht/bdboot.txt $out/share/retroshare
@@ -54,6 +55,5 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
     maintainers = [ maintainers.domenkozar ];
-    broken = true; # broken by libupnp: 1.6.21 -> 1.8.3 (#41684)
   };
 }
