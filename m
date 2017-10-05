From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pelican: pelican-quickstart created sites depend on installed bash version
Date: Thu, 05 Oct 2017 18:30:52 +0000
Message-ID: <30116.c334552590@nixpkgs.nixlore.dev>
In-Reply-To: <30116@nixpkgs.nixlore.dev>
References: <30116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30116#issuecomment-334552590
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about passing `dontPatchShebangs` to `buildPythonPackage` and then in the `postFixup` use `patchShebangs` on the individual items that do need to be patched.
