From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add systemd system sleep hook dir
Date: Fri, 28 Nov 2014 06:34:38 +0000
Message-ID: <5162.c64859793@nixpkgs.nixlore.dev>
In-Reply-To: <5162@nixpkgs.nixlore.dev>
References: <5162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5162#issuecomment-64859793
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do like the `systemd.sleepHooks` idea though. If you turn that into a proper task (oneshot systemd service) and hook that up to `post-resume.target` (as described above), you get what you're after, without patching systemd in any way.
