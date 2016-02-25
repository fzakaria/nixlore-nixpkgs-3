From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sw-raid: make mdmon start from initrd
Date: Thu, 25 Feb 2016 20:21:50 +0000
Message-ID: <13447.c188963026@nixpkgs.nixlore.dev>
In-Reply-To: <13447@nixpkgs.nixlore.dev>
References: <13447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13447#issuecomment-188963026
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From these descriptions it seems to me that we can add `mdadm-grow-continue` (should be fairly easy to add and useful) -- even if we can't test it now it seems configuration-less and should pose no problem.

`mdadm-last-resort` looks like it should be ran from initrd, so it won't be so easy -- let's skip on this one for now if everyone doesn't mind. Nevertheless it sounds very important to have it working, or you might be left with an unbootable system when your array is degraded.

`mdmonitor` sounds very optional -- let's leave it out completely.
