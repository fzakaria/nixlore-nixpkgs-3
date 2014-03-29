From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lightdm fails to start the greeter
Date: Sat, 29 Mar 2014 18:25:50 +0000
Message-ID: <2065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2065
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! After recent update from  
70798243a221c4cf1e9a30135d5ea7f326a7c8b2
to
562f937d2123d98d200e8b62bc0c41a5c69843c6

the system fails to start the lightdm display manager. The worst thing is that booting to previous configuration also stops working. Probably, the /etc files are no longer compatible with the manager. 

Running the manager with --test-mode -d shows that the greeter (a part of lightdm) reports an error:

Failed to open PAM session: Cannot make/remove an entry for the specified session

The only workaround I've found is to switch to (buggy, AFAIK) slim.
Please, fix the lightdm!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2065
