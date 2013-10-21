From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: allow to specify which package to use
Date: Mon, 21 Oct 2013 17:05:07 +0000
Message-ID: <1099.c26735837@nixpkgs.nixlore.dev>
In-Reply-To: <1099@nixpkgs.nixlore.dev>
References: <1099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1099#issuecomment-26735837
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the current approach of overriding the provided package is good and is 
how things are done in other packages. If you want to add syslog support, add 
another option and another override. If there's a real need for users to 
change the package used by the nixos module while NOT overriding pkgs.nginx, 
then having an option for this makes sense. Eg pulseaudio allows such an 
override because lots of packages depend on pkgs.pulseaudio and sometimes you 
want to make a tiny tweak without all the rebuilds, but of course at the 
expense of purity.
