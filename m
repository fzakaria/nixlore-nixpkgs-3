From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etesync-dav: init module
Date: Sat, 04 Apr 2020 08:52:26 +0000
Message-ID: <83479.c608997988@nixpkgs.nixlore.dev>
In-Reply-To: <83479@nixpkgs.nixlore.dev>
References: <83479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83479#issuecomment-608997988
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse Great idea on the test! I found [a few issues](https://github.com/NixOS/nixpkgs/compare/e011cee392ba371cbea6ff2f3c2c8ca90c1fab08..3dcb2b8d78eec8aa6e85e86251883ce9ee695f9d) as a result:

* I forgot to add it to the module-list
* In my manual tests the certs happened to be named properly (etesync.key, etesync.crt). The `install` command should explicitly set the proper names.

Anyways, the test cases are quite simple and basically just check that the login screen is reachable. I don't know if there is much else that can be tested. 

Note: I commented out a test that checks for the redirect from http -> https. I noticed this doesn't currently work. There is however already [an unreleased fix](https://github.com/etesync/etesync-dav/commit/7ecda8894273f3d0419edbb93f819837aa04ace5), so it _should_ work in the next release. @Valodim: Just an FYI about the test since you are the maintainer of the etesync-dav package. It can likely be added in the next release (> 0.16.0)
