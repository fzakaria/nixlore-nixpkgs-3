From: "mightybyte" <mightybyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: EC2 instance root partition should fill all the available space
Date: Fri, 27 Apr 2018 04:32:24 +0000
Message-ID: <39589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39589
X-GitHub-Login: mightybyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I create an EC2 instance with a large initial filesystem size, the actual partitions don't fill the space.  It's also pretty cumbersome to resize the partition, so this ends up being a pretty painful problem since `/nix` rapidly fills up.  This is similar to issue #22211, but I'm creating a separate issue because I think fixing it to work with whatever initial size you give it is a better overall fix.

### Steps to reproduce

Create an instance (I used m5.2xlarge) with the 17.09 AMI with a larger amount of initial storage (say, 10 gigs or more).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39589
