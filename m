From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/types: cast `path` type to string, when it is "path"
Date: Mon, 11 Mar 2019 07:43:44 +0000
Message-ID: <57168.c471435262@nixpkgs.nixlore.dev>
In-Reply-To: <57168@nixpkgs.nixlore.dev>
References: <57168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57168#issuecomment-471435262
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't desirable in the general case, as importing the path into the store has a key benefit: making it part of the system closure. Not copying paths will make e.g. rollbacks a lot less effective.
