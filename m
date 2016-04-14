From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dropbox-cli: minor refactoring to play nice with dropbox
Date: Thu, 14 Apr 2016 03:04:12 +0000
Message-ID: <14077.c209735152@nixpkgs.nixlore.dev>
In-Reply-To: <14077@nixpkgs.nixlore.dev>
References: <14077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14077#issuecomment-209735152
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bendlas, thanks for your elaborate response.  

`dropbox` is usable alone or with `dropbox-cli`, but `dropbox-cli` on its own is useless. 

So whoever is launching dropbox by referencing the binary would also be affected by a rename of the main dropbox binary. For people launching via the .desktop file or as a systemd user servvice, we could obviously make that transparent, but anyone using `.xprofile` or similar would be affected.

Having collissions is in my book very bad as it makes things non-deterministic and the question is now, who were are going to annoy by renaming something.
