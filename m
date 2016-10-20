From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build kernel-4.7.7
Date: Thu, 20 Oct 2016 21:26:46 +0000
Message-ID: <19698.c255233181@nixpkgs.nixlore.dev>
In-Reply-To: <19698@nixpkgs.nixlore.dev>
References: <19698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19698#issuecomment-255233181
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mrobbetts lack of testing is the primary reason. Just because a build passes doesn't mean the resulting program or combination of programs that make up the system config won't wreck your data, steal your bitcoins, and brick your hardware. Now, the test coverage is pretty weak, so you're still under significant risk, but you can be reasonably sure that basic stuff work as intended.

I'd never run anything but the latest release. Instead of using `nix-channel`, you can track the corresponding branch in the nixpkgs-channels repository, cherry-picking whatever additional stuff you need from upstream master. I develop stuff against a dedicated tree.
Use the -small channels if you always want the latest bugs, but I'd avoid the full unstable channel because it can get stuck for weeks at a time. I don't know your constraints etc of course, so these are just general remarks/my opinion.
