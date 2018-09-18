From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build pytorch
Date: Tue, 18 Sep 2018 08:53:32 +0000
Message-ID: <46032.c422311784@nixpkgs.nixlore.dev>
In-Reply-To: <46032@nixpkgs.nixlore.dev>
References: <46032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46032#issuecomment-422311784
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jyp,
I skimmed through your logs, the suspicious line I saw is
```Error: failed to parse the list of possible procesors in /sys/devices/system/cpu/possible```

In my case that file contains this:
```
$ cat /sys/devices/system/cpu/possible
0-11
```
Are you using single-processor system or some kind of virtualization?
