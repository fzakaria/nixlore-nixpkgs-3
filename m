From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AWS AMI for 20.03
Date: Sat, 25 Apr 2020 21:07:43 +0000
Message-ID: <85857.c619440872@nixpkgs.nixlore.dev>
In-Reply-To: <85857@nixpkgs.nixlore.dev>
References: <85857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85857#issuecomment-619440872
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know how to build the release AMI and put it on a personal AWS S3 bucket (I'm using one now for my NixOps AWS cluster), but do not have the permissions to upload it on the official account.

@DzmitrySudnik about 2 months ago I followed this process, which you can use if you're looking to unblock yourself:

```console
# Create the actual AMI
$ nix-build nixos/release.nix -vA amazonImage.x86_64-linux
```
then follow these instructions to upload using `aws s3 cp`:
https://github.com/NixOS/nixpkgs/blob/master/nixos/maintainers/scripts/ec2/create-amis.sh

Then on NixOps you set `deployment.ec2.ami` to your custom AMI.  You can also use this to bake in pkgs to the AMI so there's less startup time if you know you'll be downloading specific things on provisioning startup otherwise.
