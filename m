From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: make language plugins optional
Date: Fri, 19 Feb 2016 17:14:27 +0000
Message-ID: <13092.c186309833@nixpkgs.nixlore.dev>
In-Reply-To: <13092@nixpkgs.nixlore.dev>
References: <13092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13092#issuecomment-186309833
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aneeshusa lazy evaluation. It only evaluates what it needs, when it needs it. pync does not work on Linux, but that is something you only find out when you evaluate the function that builds pync. In weechat there is the line `++ optionals stdenv.isDarwin [ pync libobjc ]`. Only on a Darwin machine is pync eventually added to the buildInputs and thus evaluated itself.
