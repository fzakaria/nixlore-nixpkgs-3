From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tests: broken for docker-tools and kubernetes
Date: Sun, 25 Feb 2018 11:40:35 +0000
Message-ID: <35505.c368302443@nixpkgs.nixlore.dev>
In-Reply-To: <35505@nixpkgs.nixlore.dev>
References: <35505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35505#issuecomment-368302443
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any idea what the Discard is doing? If I comment it out, it builds, but I'm not sure the hashes produced are correct.

	if _, err = io.Copy(ioutil.Discard, ts); err != nil {
		fmt.Println(err)
		os.Exit(1)
	}
