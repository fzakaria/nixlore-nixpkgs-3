From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Backports misc. fixes for the new ofborg eval time checks
Date: Fri, 19 Oct 2018 02:21:42 +0000
Message-ID: <48692.c431223946@nixpkgs.nixlore.dev>
In-Reply-To: <48692@nixpkgs.nixlore.dev>
References: <48692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48692#issuecomment-431223946
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The vim changes are only necessary if you want to do some evaluation inside of `vimPackages` with `allowAliases = false` set. So it's probably less of a priority to backport that, but still relevant if you want `allowAliases` to always work. I believe we did the changes in a way that there isn't any incompatibility, except if you use aliases inside of the vimPlugins expressions in nixpkgs it will throw an error.
