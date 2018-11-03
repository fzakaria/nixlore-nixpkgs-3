From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidsdk: Re-add emulator
Date: Sat, 03 Nov 2018 08:50:44 +0000
Message-ID: <49515.c435571663@nixpkgs.nixlore.dev>
In-Reply-To: <49515@nixpkgs.nixlore.dev>
References: <49515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49515#issuecomment-435571663
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, the problem seems to be not including emulator/lib64/qt/lib into the LD_LIBRARY_PATH. Well, this is getting tedious. I am not going to manually figure out which binary needs which.

I suggest that we plainly revert https://github.com/NixOS/nixpkgs/commit/950608bae0b4fd15d603c5ec4686c170df85a1d3#diff-8732e6195b98297321a5343f293624cfL68 and then work on a plan to merge https://discourse.nixos.org/t/my-revised-experimental-android-build-functions/923

This is a dead-end here.
