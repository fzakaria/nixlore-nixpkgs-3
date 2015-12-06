From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl --user stopped working
Date: Sun, 06 Dec 2015 22:23:25 +0000
Message-ID: <11480.c162354105@nixpkgs.nixlore.dev>
In-Reply-To: <11480@nixpkgs.nixlore.dev>
References: <11480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11480#issuecomment-162354105
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I wasn't aware that systemd stores stuff in /run/user but indeed that's where some control sockets seem to be lying around!

So a quick way to try the new systemd would be `curl https://github.com/dezgeg/nixpkgs/commit/1f9cea944c5811cb2be374b9bb4c2403463998fc.patch | git am` on top of whatever nixpkgs commit you're currently running. (https://github.com/dezgeg/systemd/tree/nixos-v228 is just a trivial rebase of nixos-v227 to the new version)
