From: "adevress" <adevress@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve slurm job scheduler packaging
Date: Fri, 27 May 2016 21:07:27 +0000
Message-ID: <15673.c222253354@nixpkgs.nixlore.dev>
In-Reply-To: <15673@nixpkgs.nixlore.dev>
References: <15673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15673#issuecomment-222253354
X-GitHub-Login: adevress
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm I did the rebase

@joachifm  @lancelotsix Yes they are libtool files, they are only used by libtool for "embedded builds" and useless in this configuration. Most of the Linux distributions normally strip them off. In this precise case, I remove them explicitly because they can generate some conflicts with buggy slurm lua plugins and do not bring any benefits.
