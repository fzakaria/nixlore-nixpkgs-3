From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: libgcrypt removal
Date: Sun, 20 Dec 2026 14:17:05 +0000
Message-ID: <573961.c7888278181@nixpkgs.nixlore.dev>
In-Reply-To: <573961@nixpkgs.nixlore.dev>
References: <573961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573961#issuecomment-7888278181
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220141705.EBThePT7kqSnm_k4uJcXu-ccJ4EutG6rLuwrVluWPuU@z>

I went through all direct dependencies to remove as much as possible, these are the more important ones left:

### webkitgtk: 
Beginning with 2.56.0 in March we can switch it to openssl: https://github.com/WebKit/WebKit/pull/75881

### kwallet/gnome-keyring/gcr_3:
These should be replaced in a larger effort with the newer and more modern oo7 backend, Fedora already did this for gnome: https://fedoraproject.org/wiki/Changes/oo7_Secrets_Service_Provider

### Others:
- the gnutaler ecosystem
- the vlc ecosystem
- collectd
- wireshark
- lightdm
