From: "ljli" <ljli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: earlyoom service: Cannot configure second part of -m/-s parameters
Date: Fri, 27 Mar 2020 18:20:22 +0000
Message-ID: <83504.c605195917@nixpkgs.nixlore.dev>
In-Reply-To: <83504@nixpkgs.nixlore.dev>
References: <83504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83504#issuecomment-605195917
X-GitHub-Login: ljli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems they changed the behavior of the flag: https://github.com/rfjakob/earlyoom/commit/bcd1ad483733522fdc52b6ddb513b766e3c4f43f.
Previously it only accepted one value and always SIGKILL'd, now it still uses the limit in case one value is passed but tries SIGTERM instead of SIGKILL.
Personally I would like `freeMemThreshold` and `freeSwapThreshold` to be used in both tuple components to restore the original behavior.
The new flag behavior could be covered with new options `freeMemThreshold{SigKill,SigTerm}` respective `freeSwapThreshold{SigKill,SigTerm}` that would be mutually exclusive with `freeMemThreshold` respective `freeSwapThreshold`.
On the other hand the changed behavior was introduced some time ago in e5508a4f2817885fde9289593ceee5058060410d, so theoretical someone could rely on the new behavior.
