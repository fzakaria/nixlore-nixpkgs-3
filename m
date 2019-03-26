From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run check phase by default
Date: Tue, 26 Mar 2019 20:07:42 +0000
Message-ID: <33599.c476827083@nixpkgs.nixlore.dev>
In-Reply-To: <33599@nixpkgs.nixlore.dev>
References: <33599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33599#issuecomment-476827083
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would only be possible with something like @Profpatsch's `withTests` (not yet merged), and effectively only for install-time tests.
Regular (between build and install) tests can change the build result, and I imagine it would be hard to sandbox them without breaking a lot of tests.
