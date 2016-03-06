From: "whiteley" <whiteley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chefdk: enhancement
Date: Sun, 06 Mar 2016 22:04:15 +0000
Message-ID: <12484.c193005179@nixpkgs.nixlore.dev>
In-Reply-To: <12484@nixpkgs.nixlore.dev>
References: <12484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12484#issuecomment-193005179
X-GitHub-Login: whiteley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused by a couple of things here, sorry if I'm missing something
- `chef` is included but is a runtime dependency of `chef-dk` and would be included automatically
- `chef-dk` is removed entirely which is the entire purpose of this package
- `knife-solo` and `knife-solo_data_bag` are not an official part of the [Chef DK](https://github.com/chef/chef-dk/blob/master/omnibus/config/projects/chefdk.rb)

I'm excited to see some movement on this package after I was unable to get any feedback on my concerns earlier but I think this is headed in a direction that creates yet more confusion. I think that a NixOS package called "chefdk" should be as close as possible to the upstream packages offered for other distributions. Additional tools regardless of popularity should be punted to a "chefdk-extras" or similar.
