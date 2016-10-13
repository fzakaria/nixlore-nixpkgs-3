From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Firewall should automatically allow ports for enabled services.
Date: Thu, 13 Oct 2016 05:52:10 +0000
Message-ID: <19504.c253420636@nixpkgs.nixlore.dev>
In-Reply-To: <19504@nixpkgs.nixlore.dev>
References: <19504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19504#issuecomment-253420636
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While it is true that services can be configured to enable their ports, as @tohl mentions not all users want this.

Adding an option to the NixOS firewall that would say "Yes I want services to enable their ports" would allow services to conveniently enable their ports, while giving users the freedom to disable that option and manage all their ports manually.

Right now there are no options specifying whether services should be allowed to configure the firewall. This means that if they are doing it, like openssh, they aren't giving users the flexibility of choice. It also means that most services won't be written to enable their ports as the only way to do so is without the users explicit consent.

I believe adding an option to the firewall module that services could then respect would be an ideal solution as it would allow more flexibility then we currently have.
