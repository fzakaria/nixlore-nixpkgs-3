From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] amazon ec2 and ami fixes
Date: Sun, 09 Oct 2016 23:25:58 +0000
Message-ID: <19031.c252520532@nixpkgs.nixlore.dev>
In-Reply-To: <19031@nixpkgs.nixlore.dev>
References: <19031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19031#issuecomment-252520532
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have seen this line before...

```
ln: failed to create symbolic link '/root/.nix-defexpr/channels/channels': Read-only file system
```

Reboot of the instance helped, the second time around it got the configuration and rebuild was triggered, I haven't reported this because it happened only few times during my debugging, at the time... I have literally ran 6 instances and even more tries per one ec2 instance.

To fix this... my guess would be to check, where the channels link is being created in bash code, It might be outside the scope of this pull request, because it might be in nix-channel command, according to the output
