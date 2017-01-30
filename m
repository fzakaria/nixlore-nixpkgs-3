From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use breeze-plymouth
Date: Mon, 30 Jan 2017 14:53:37 +0000
Message-ID: <22292.c276082535@nixpkgs.nixlore.dev>
In-Reply-To: <22292@nixpkgs.nixlore.dev>
References: <22292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22292#issuecomment-276082535
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm aware of this issue. Unfortunately, I've never been able to get even plain plymouth working on my development machine; something about graphics drivers. The proximate cause is some reference not being removed as necessary. It's rather hard to debug as-is because there isn't a single package one can build to test this issue. So, a good first step might be factoring out the appropriate stage (I think it's stage-2) into a standalone package.
