From: "susfly" <susfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Patches for WPA/WPA2 KRACK
Date: Wed, 18 Oct 2017 14:41:18 +0000
Message-ID: <30466.c337614244@nixpkgs.nixlore.dev>
In-Reply-To: <30466@nixpkgs.nixlore.dev>
References: <30466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30466#issuecomment-337614244
X-GitHub-Login: susfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in "0005-Prevent-installation-of-an-all-zero-TK.patch"
@@ -219,6 +219,7 @@ struct wpa_ptk {
 	size_t kck_len;
 	size_t kek_len;
 	size_t tk_len;
+	int installed; /* 1 if key has already been installed to driver */
 };
 
I found “installed” item did not been initiated, but first used in wpa_supplicant_process_1_of_4 to judge if reinstall or not.  I have found through all the sm->ptk, but did not found any value assign or memset,  as we know if it's not initated, "installed" could be any value in some platform.  Does anybody know that?
