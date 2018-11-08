From: "cristiam86" <cristiam86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix root volume resizing on EC2 KVM instances (M5, C5, etc)
Date: Thu, 08 Nov 2018 08:46:15 +0000
Message-ID: <39164.c436917065@nixpkgs.nixlore.dev>
In-Reply-To: <39164@nixpkgs.nixlore.dev>
References: <39164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39164#issuecomment-436917065
X-GitHub-Login: cristiam86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the solution [here](https://stackoverflow.com/a/52563443/637623)

TLDR: if your partition name is **nvme0n1p1**, then your growpart command should be like this
`sudo growpart /dev/nvme0n1 1` (without the letter '**p**')
