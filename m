From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cache.nixos.org sometimes unreachable
Date: Tue, 28 Feb 2017 20:32:28 +0000
Message-ID: <14874.c283152485@nixpkgs.nixlore.dev>
In-Reply-To: <14874@nixpkgs.nixlore.dev>
References: <14874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14874#issuecomment-283152485
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try to access a cache URL via Chromium I'm getting the following response (in case it helps):

> CloudFront is currently experiencing problems with requesting objects from Amazon S3.

But basically that's what @fpletz already said :smile:.

(Can't upload a screenshot for some reason...)

Update: For some strange reason e.g. `lynx https://cache.nixos.org/fi3nnmwg5cbw4lr0id3yahv812bwivaa.narinfo` works perfectly fine while `download-from-binary-cache.pl` and Chromium still don't work (tired at least 10x with each tool). The only difference I noticed is that lynx makes a new DNS lookup every time (but theoretically that shouldn't make such a big difference but it might be related to getting the right A record).

Update2: For me it's working fine now :smile: - The problem was probably related to DNS (DNS updates can take some times to propagate even though CloudFront is using short TTLs - But this wouldn't explain why it suddenly sopped working...).

Update3: From https://status.aws.amazon.com/:

> Increased Error Rates
>
> Update at 12:52 PM PST: We are seeing recovery for S3 object retrievals, listing and deletions. We continue to work on recovery for adding new objects to S3 and expect to start seeing improved error rates within the hour.
>
> Update at 11:35 AM PST: We have now repaired the ability to update the service health dashboard. The service updates are below. We continue to experience high error rates with S3 in US-EAST-1, which is impacting various AWS services. We are working hard at repairing S3, believe we understand root cause, and are working on implementing what we believe will remediate the issue.

Seems like this is an AWS S3 problem and probably not caused by anything we did.
