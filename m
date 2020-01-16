From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluidasserts: init at 20.1.22554
Date: Thu, 16 Jan 2020 23:42:11 +0000
Message-ID: <77787.rc367705866@nixpkgs.nixlore.dev>
In-Reply-To: <77787.patch.8f79b85c8f0f@nixpkgs.nixlore.dev>
References: <77787@nixpkgs.nixlore.dev> <77787.patch.8f79b85c8f0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77787#discussion_r367705866
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fluidasserts/default.nix b/pkgs/development/python-modules/fluidasserts/default.nix
> @@ -0,0 +1,187 @@
> [...]
> +      test/test_cloud_aws_cloudformation_elb2.py \
> +      test/test_cloud_aws_cloudformation_fsx.py \
> +      test/test_cloud_aws_cloudformation_iam.py \
> +      test/test_cloud_aws_cloudformation_kms.py \
> +      test/test_cloud_aws_cloudformation_rds.py \
> +      test/test_cloud_aws_cloudformation_s3.py \
> +      test/test_cloud_aws_cloudformation_secretsmanager.py \
> +      test/test_format_apk.py \

you could use bash expansion to make this not so repetitive:
```suggestion
      test/test_format_{apk,file,jks,jwt,pdf,pkcs12,string}.py \
```
example:
```
$ echo test/test_format_{apk,file,jks,jwt,pdf,pkcs12,string}.py
test/test_format_apk.py test/test_format_file.py test/test_format_jks.py test/test_format_jwt.py test/test_format_pdf.py test/test_format_pkcs12.py test/test_format_string.py
```
