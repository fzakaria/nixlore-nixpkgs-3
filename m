From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Tensorflow1.3 dependencies
Date: Thu, 24 Aug 2017 19:51:06 +0000
Message-ID: <28530.c324738853@nixpkgs.nixlore.dev>
In-Reply-To: <28530@nixpkgs.nixlore.dev>
References: <28530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28530#issuecomment-324738853
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I don't think I made myself so clear :)

I'm thinking to remove *tensorboard*  from the dependencies of tensorflow (core). Tensorboard is the visualization engine of tensorflow. According to my tests it isn't required to run tensorflow models --- only to visualize the results. So as far as I understand tensorboard is not a necessary component and should be dropped from the dependencies of tensorflow --- even upstream. 

Now, we have then the opportunity to remove tensorboard entirely from nixpkgs; and in turn its dependencies, including bleach 1.5.
