From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add stubby resolver daemon service module
Date: Mon, 14 May 2018 07:38:32 +0000
Message-ID: <38667.c388724688@nixpkgs.nixlore.dev>
In-Reply-To: <38667@nixpkgs.nixlore.dev>
References: <38667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38667#issuecomment-388724688
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been running this since a few days together with systemd-resolved and it works fine. I guess you'll just have to squash the commits to have this PR merged.

@baroncharlus, have you had a look at the [upstream systemd service](https://github.com/getdnsapi/stubby/blob/develop/systemd/stubby.service)? I wonder if we should set the working directory as well. This seems to be of interest for zero configuration DNSSEC. (See also `appdata_dir` in Stubby's config.)
