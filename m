From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub: Add `boot.loader.grub.extraGrubInstallArgs` option
Date: Fri, 03 Jul 2020 02:52:19 +0000
Message-ID: <85895.c653309518@nixpkgs.nixlore.dev>
In-Reply-To: <85895@nixpkgs.nixlore.dev>
References: <85895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85895#issuecomment-653309518
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have reworked the way JSON is used to store contents in `/boot/grub/state` to make it more general, and put an end to the line-based unstructured serialisation format.

Details:

The `/boot/grub/state` file remembers all arguments/parameters of the last successful `install-grub` run (to avoid unnecessary installation of e.g. the GRUB MBR on every `nixos-rebuild` run, which takes a couple seconds and would make no-op rebuilds slow), and the serialisation format that the state file used so far is line-based, which worked so far because there was only 1 word on each line. But as soon as you want to serialise something into it that is a list or can even contain newlines, it gets very messy and likely incorrect, so I use JSON instead and we'll use that going forward.

I reworked the the way this works (with my last force-push), so now it's not just a single JSON list for the new param I've added, but a JSON object on line 6 of the state file, which can take care of all further parameters that need to be added in the future, as structured data with automatic, correct escaping (as correct as you can make it with Perl; this contribution took a long time and way longer than this type of work should take in 2020).

Example of what the state file looks like now:

```
[root@nixos:~]# cat /boot/grub/state 
grub
2.04
no
/dev/vdb
/boot
{"extraGrubInstallArgs":[]}
```

So, further changes should go into the JSON object in the last line.
