From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireguard: 0.0.20190406 -> 0.0.20190531 and Change peers without tearing down the interface, handle DNS failures better
Date: Mon, 03 Jun 2019 09:50:09 +0000
Message-ID: <62325.c498190266@nixpkgs.nixlore.dev>
In-Reply-To: <62325@nixpkgs.nixlore.dev>
References: <62325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62325#issuecomment-498190266
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It actually seems the two commands `wg set ... peer ....` and `ip route ...` are created but in a peer unit file and that unit file isn't properly started. See:
```
[08:56] <clever> have you tried restarting the peer unit?
[08:56] <hyper_ch2> systemctl restart wireguard-wg_ons --> same result
[08:57] <clever> the peer unit, not that one
[08:57] <hyper_ch2> I have no idea how to do that
[08:57] <clever> systemctl restart wireguard-wg_ons-peer-enDIyyZaperJVAk-GxsTEHx-VlxCEZ9PM1uCvoO-Km8\x3d.service
[08:57] <clever> didnt copy the whole thing, oops
[08:58] <hyper_ch2> Failed to restart wireguard-wg_ons-peer-enDIyyZaperJVAk-GxsTEHx-VlxCEZ9PM1uCvoO-Km8x3d.service: Unit wireguard-wg_ons-peer-enDIyyZaperJVAk-GxsTEHx-VlxCEZ9PM1uCvoO-Km8x3d.service not found.
[08:58] <hyper_ch2> the backslash in there is really, really annoying
[08:58] <clever> try \\
[08:58] <clever> and i agree
[08:59] <hyper_ch2> clever: now it works
[...]
[08:59] <hyper_ch2> still, after reboot, it doesn't work anymore
[09:00] <clever> hyper_ch2: sounds like the peer units just need more wantedby flags, which would be a bug
[...]
[09:08] <hyper_ch2> clever: so, what's the solution?
[09:09] <clever> hyper_ch2: the peer units likely need to be improved, to auto-run on bootup
```
