From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [19.03] terraform: 0.12.3 -> 0.12.6
Date: Mon, 12 Aug 2019 23:33:46 +0000
Message-ID: <66530.c520632497@nixpkgs.nixlore.dev>
In-Reply-To: <66530@nixpkgs.nixlore.dev>
References: <66530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66530#issuecomment-520632497
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's tempting to backport this because it includes lots of bug fixes and looking at the minor version upgrade appears to be a backwards compatible release.

0.12.6 does however include the following change in existing behavior:

backend/s3: After this update, the AWS Go SDK will prefer credentials found via the AWS_PROFILE environment variable when both the AWS_PROFILE environment variable and the AWS_ACCESS_KEY_ID and AWS_SECRET_ACCESS_KEY environment variables are statically defined. Previously the SDK would ignore the AWS_PROFILE environment variable, if static environment credentials were also specified. This is listed as a bug fix in the AWS Go SDK release notes. (https://github.com/hashicorp/terraform/pull/22253)

Note that this behavior is going to be reverted back in a new release  (https://github.com/hashicorp/terraform/issues/22363). 

Terraform seems to cut a release every two/three weeks. So what we could do is wait for the release which reverts this behavior back and backport that. I expect this to happen soon since the last release is already two weeks ago. Then we have an upgrade including lots of bug fixes which doesn't break backward compatibility. I think that warrants a backport.
