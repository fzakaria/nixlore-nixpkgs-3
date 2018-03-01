From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infiniband-diags: init at 2.0.0
Date: Thu, 01 Mar 2018 12:02:00 +0000
Message-ID: <36152.c369570700@nixpkgs.nixlore.dev>
In-Reply-To: <36152@nixpkgs.nixlore.dev>
References: <36152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36152#issuecomment-369570700
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After generating an `lft-output` and `ibnetdiscover-cache`, `check_lft_balance.pl -l ~/lft-output -i ~/ibnetdiscover-cache` now gets as far as

    iblinkinfo: option requires an argument -- 'S'

apparently from

        $iblinkinfo_output = `iblinkinfo --load-cache $ibnetdiscover_cache -S $switch_guid`;

So, I may need to get an IB switch before I can test that properly... fortunately, they're not too expensive. :smile:
