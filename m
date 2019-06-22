From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bazel: add fixed output test case
Date: Sat, 22 Jun 2019 11:22:54 +0000
Message-ID: <63645.c504657083@nixpkgs.nixlore.dev>
In-Reply-To: <63645@nixpkgs.nixlore.dev>
References: <63645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63645#issuecomment-504657083
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like my hack is not actually necessary, since `bazel` is already in `nativeBuildInputs` of the fixed output derivation and therefore any change to bazel will re-trigger the fixed  output derivation build.

I seem to remember that I had some problems with `fetchpatch` not getting re-evaluated even though `patchutils` had changed, but apparently that is not the case here for some reason :thinking: 

Anyway, I'll remove the hack.
