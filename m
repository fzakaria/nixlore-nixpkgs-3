From: "jacobvosmaer" <jacobvosmaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: Install and fixup vendorised gitlab-shell
Date: Tue, 02 Apr 2019 12:43:48 +0000
Message-ID: <58545.c478978118@nixpkgs.nixlore.dev>
In-Reply-To: <58545@nixpkgs.nixlore.dev>
References: <58545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58545#issuecomment-478978118
X-GitHub-Login: jacobvosmaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(speaking as Gitaly maintainer) if you want to avoid problems like this in the future, perhaps consider removing `ruby/spec` and then copy everything else?

See for instance how omnibus-gitlab currently does it: https://gitlab.com/gitlab-org/omnibus-gitlab/blob/c29b0b3b920d352bddfccf1589983eaeedd9dfb6/config/software/gitaly.rb#L52
