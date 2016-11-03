From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildImage breaks with docker 1.12.1
Date: Thu, 03 Nov 2016 16:55:49 +0000
Message-ID: <19477.c258204253@nixpkgs.nixlore.dev>
In-Reply-To: <19477@nixpkgs.nixlore.dev>
References: <19477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19477#issuecomment-258204253
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at [this issue](https://github.com/goldmann/docker-squash/issues/118) it looks like it could be that there are some duplicated paths amongst the layers... I don't know enough about how docker layers work to understand what to do here but maybe extracting the tarball and running `tar -tf` on some of the layers would elucidate a bit?
