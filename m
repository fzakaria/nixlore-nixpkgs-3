From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up libpostal
Date: Mon, 09 Apr 2018 07:45:23 +0000
Message-ID: <38024.c379664129@nixpkgs.nixlore.dev>
In-Reply-To: <38024@nixpkgs.nixlore.dev>
References: <38024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38024#issuecomment-379664129
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the output of `fetchurl` in this case? If I were to use it on the data files? Here is where they use to specify the data download: https://github.com/openvenues/libpostal/blob/master/src/libpostal_data

Note that the only output binary that `libpostal` creates is `libpostal_data` which is used to update or download new data files. In this case, I feel like this means that the data files should be a mutable location. But other then $HOME, where else can mutable data files exist on NixOS?

Alternatively, should then `libpostal_data` just be removed from `$out/bin`?
