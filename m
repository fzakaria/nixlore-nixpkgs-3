From: "jiridanek" <jiridanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake is unable to `find_package(Ruby)` because of unusual `with-soname` in ruby package
Date: Sun, 12 Apr 2020 16:25:28 +0000
Message-ID: <85001.c612641237@nixpkgs.nixlore.dev>
In-Reply-To: <85001@nixpkgs.nixlore.dev>
References: <85001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85001#issuecomment-612641237
X-GitHub-Login: jiridanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin I think not. Assuming that `--with-soname` really sets the filename of .so files, and not just the soname field in the .so ELF object (something I did not check), then there still would be the leading `v` and underscores where periods are expected by CMake. That is, `libruby-v2_6_5.so` instead of `libruby-2.6.5.so`

edit: do you remember why `--with-soname` got added in the first place?
