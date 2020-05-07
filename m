From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Some performance optimizations to dockerTools.build{,Layered}Image
Date: Thu, 07 May 2020 02:01:15 +0000
Message-ID: <87154.c624985036@nixpkgs.nixlore.dev>
In-Reply-To: <87154@nixpkgs.nixlore.dev>
References: <87154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87154#issuecomment-624985036
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding a little more context, some of the reason for the original slowness is the inefficiency of appending to TAR files - see http://tiamat.name/blogposts/fast-appending-files-to-tar-archive-is-impossible/

The portions of this change that eliminate the separate pass with `tarsum` are less dramatic in their effect, but still significant.

We have a case with a client where a sizeable image built with `buildImage` takes around 4-5 minutes, while `buildLayeredImage` takes 20 minutes with the same contents: the changes in this PR bring the latter down to around 12 minutes, but further opportunities exist for improvements. In particular, multiple layer tar files are currently realised on disk before being joined into an overall archve, but this intermediate storage could likely be eliminated. It might be that a tailored program for this task would be the right approach. It would also be ideal to unify the code paths for `buildImage` and `buildLayeredImage`.
