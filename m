From: "pleshevskiy" <pleshevskiy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos containers: containers/*/var/empty not removable, even by root
Date: Tue, 30 Aug 2022 02:43:58 +0000
Message-ID: <63028.c1231076585@nixpkgs.nixlore.dev>
In-Reply-To: <63028@nixpkgs.nixlore.dev>
References: <63028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63028#issuecomment-1231076585
X-GitHub-Login: pleshevskiy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found the reason.

If you create a container in a container and delete the parent container, it will not delete empty in the child container.
