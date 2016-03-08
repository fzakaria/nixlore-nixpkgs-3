From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Okular now extremely slow at rendering EPUB documents
Date: Tue, 08 Mar 2016 16:32:39 +0000
Message-ID: <9644.c193851610@nixpkgs.nixlore.dev>
In-Reply-To: <9644@nixpkgs.nixlore.dev>
References: <9644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9644#issuecomment-193851610
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra Could you check the qt version used by the different okular versions. I think the issue may come with Qt4.8.7.
I have narrowed the issue between 7acbdcd02b52fd99a826b16c832888dbff64088f and 317dd06aa438fb2e49a578a7bbefc5ed677cdc13... But then the cache misses derivations, and I do not want to bisect local qt/kde builds.

The range contains 16b40c7b which is the most probable cause for the issue.

I have cherry-picked 16b40c7b on top of 7acbdcd02b52fd99a826b16c832888dbff64088f, and we will see if it makes okular freeze.

Hang tight !

PS: I think the upstream issue is related to yours, as the freeze described appeared nearly at the same time as your issue. As I see it,  "Okular freezes on big files" == "Okular is slow on normal files".
