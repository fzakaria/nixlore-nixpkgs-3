From: "cmfwyp" <cmfwyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Infinality: update fontconfig-ultimate, add cairo patches
Date: Sat, 20 Aug 2016 02:29:45 +0000
Message-ID: <17846.c241173643@nixpkgs.nixlore.dev>
In-Reply-To: <17846@nixpkgs.nixlore.dev>
References: <17846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17846#issuecomment-241173643
X-GitHub-Login: cmfwyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue was that `useEncumberedCode` was a toggle for Infinality rather than just for subpixel rendering, but that is fixed now that there are separate parameters for both, which essentially makes option 2 possible.

My thought was that ultimately (not for 16.09), the values of the `useInfinality` and `enableInfinality` parameters for the packages that have such patches could be changed by `fonts.fontconfig.ultimate.enable`.
