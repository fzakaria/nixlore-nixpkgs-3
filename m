From: "vanceism7" <vanceism7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hibernate acts the same as shut down
Date: Thu, 10 Oct 2019 21:02:32 +0000
Message-ID: <70548.c540794260@nixpkgs.nixlore.dev>
In-Reply-To: <70548@nixpkgs.nixlore.dev>
References: <70548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70548#issuecomment-540794260
X-GitHub-Login: vanceism7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey wanted to report in, I managed to get hibernate working. For me, I had to add my swap device to the `boot.resumeDevice` entry in my `configuration.nix` file

e.g: (I followed the nix installation tutorial, so my swap is on `/dev/sda2`)
```
boot.resumeDevice = "/dev/sda2";
```

And now my hibernate is working fine
