From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapproxy: Added additional dependency boto3, needed for s3 cache support
Date: Tue, 18 Feb 2020 06:50:43 +0000
Message-ID: <80410.c587306091@nixpkgs.nixlore.dev>
In-Reply-To: <80410@nixpkgs.nixlore.dev>
References: <80410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80410#issuecomment-587306091
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @jonringer , 

As per https://mapproxy.org/docs/nightly/caches.html#s3

**s3**

New in version 1.10.0.

New in version 1.11.0: region_name, endpoint_url and access_control_list

Store tiles in a Amazon Simple Storage Service (S3) or any other S3 compatible object storage.

**Requirements**

You will need the Python boto3 package. You can install it in the usual way, for example with pip install boto3. 


Also : import of boto3 is required inside mapproxy, when trying to use s3.
https://github.com/mapproxy/mapproxy/blob/master/mapproxy/cache/s3.py#L29

Please suggest.
Thanks.
