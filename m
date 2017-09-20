From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `dockerTools.pullImage` fails to pull image when behind corporate proxy
Date: Wed, 20 Sep 2017 07:06:52 +0000
Message-ID: <29271.c330764424@nixpkgs.nixlore.dev>
In-Reply-To: <29271@nixpkgs.nixlore.dev>
References: <29271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29271#issuecomment-330764424
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kuznero I think this issue is not related to the previous one, so it would have been better to open a new one :)

I think the problem comes with your base image but it has been updated. So if you could update it:
```
nix-build -E 'with import <nixpkgs> {}; pkgs.dockerTools.pullImage { imageName = "alpine"; imageTag = "3.3"; sha256 = "00qw04qkjmbim2ykr032v0rq5j0arggwd04b69ib5pcrcds22rsn";}' --check
```
And maybe this will solve your issue.
