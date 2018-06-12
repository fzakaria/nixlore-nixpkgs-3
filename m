From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: android-studio requires KVM?
Date: Tue, 12 Jun 2018 22:20:12 +0000
Message-ID: <41703.c396753053@nixpkgs.nixlore.dev>
In-Reply-To: <41703@nixpkgs.nixlore.dev>
References: <41703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41703#issuecomment-396753053
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 How would I do that? running `strace android-studio` and then launching the avd manager doesn't seem to be doing the right thing, but I don't see how to run the avd manager from the command line.

Also, I'm starting to think this might be an ELF problem. There are a whole bunch of executables android-studio downloaded into `~/Android` that seem to have the wrong rpath and interpreter. Is there a way to search through all executables in a directory and patchelf them all to the right paths? What would the "right paths" even be?
