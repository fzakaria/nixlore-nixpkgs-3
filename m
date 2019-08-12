From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [19.03] terraform: 0.12.3 -> 0.12.6
Date: Mon, 12 Aug 2019 21:40:39 +0000
Message-ID: <66530.c520606238@nixpkgs.nixlore.dev>
In-Reply-To: <66530@nixpkgs.nixlore.dev>
References: <66530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66530#issuecomment-520606238
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmahut Good approach! Would it be possible to add that to the PR template for release branches, as one of the questions? That way, people trying to submit upgrades on stable branch can decide early if it's worth creating a PR or not?

This upgrade fixes quite a lot of issues, btw (from: https://github.com/hashicorp/terraform/blob/v0.12.6/CHANGELOG.md):

0.12.6 (July 31, 2019)

NOTES:

    backend/s3: After this update, the AWS Go SDK will prefer credentials found via the AWS_PROFILE environment variable when both the AWS_PROFILE environment variable and the AWS_ACCESS_KEY_ID and AWS_SECRET_ACCESS_KEY environment variables are statically defined. Previously the SDK would ignore the AWS_PROFILE environment variable, if static environment credentials were also specified. This is listed as a bug fix in the AWS Go SDK release notes. (#22253)

NEW FEATURES:

    backend/oss: added support for assume role config (#22186)
    config: Resources can now use a for_each meta-argument (#17179)

ENHANCEMENTS:

    backend/s3: Add support for assuming role via web identity token via the AWS_WEB_IDENTITY_TOKEN_FILE and AWS_ROLE_ARN environment variables (#22253)
    backend/s3: Support automatic region validation for me-south-1. For AWS operations to work in the new region, the region must be explicitly enabled as outlined in the AWS Documentation (#22253)
    connection/ssh: Improve connection debug messages (#22097)

BUG FIXES:

    backend/remote: remove misleading contents from error message (#22148)
    backend/s3: Load credentials via the AWS_PROFILE environment variable (if available) when AWS_PROFILE is defined along with AWS_ACCESS_KEY_ID and AWS_SECRET_ACCESS_KEY (#22253)
    config: Improve conditionals to returns the correct type when dynamic values are present but unevaluated (#22137)
    config: Fix panic when mistakingly using dynamic on an attribute (#22169)
    cli: Fix crash with reset connection during init (#22146)
    cli: show all deposed instances and prevent crash in show command (#22149)
    configs/configupgrade: Fix crash with nil hilNode (#22181)
    command/fmt: now formats correctly in presence of here-docs (#21434)
    helper/schema: don't skip deprecation check during validation when attribute value is unknown (#22262)
    plugin/sdk: allow MinItems > 1 when dynamic blocks (#22221)
    plugin/sdk: fix reflect panics in helper/schema validation (#22236)

0.12.5 (July 18, 2019)

ENHANCEMENTS:

    command/format: No longer show no-ops in terraform show, since nothing will change (#21907)
    backend/s3: Support for assuming role using credential process from the shared AWS configuration file (support profile containing both credential_process and role_arn configurations) (#21908)
    connection/ssh: Abort ssh connections when the server is no longer responding (#22037)
    connection/ssh: Support ssh diffie-hellman-group-exchange-sha256 key exchange (#22037)

BUG FIXES:

    backend/remote: fix conflict with normalized config dir and vcs root working directory (#22096)
    backend/remote: be transparent about what filesystem prefix Terraform is uploading to the remote system, and why it's doing that (#22121)
    configs: Ensure diagnostics are properly recorded from nested modules (#22098)
    core: Prevent inconsistent final plan error when using dynamic in a set-type block (#22057)
    lang/funcs: Allow null values in compact function (#22044)
    lang/funcs: Pass through empty list in chunklist (#22119)

0.12.4 (July 11, 2019)

NEW FEATURES:

    lang/funcs: new abspath function returns the absolute path to a given file (#21409)
    backend/swift: support for user configured state object names in swift containers (#17465)

BUG FIXES:

    core: Prevent crash when a resource has no current valid instance (#21979)
    plugin/sdk: Prevent empty strings from being replaced with default values (#21806)
    plugin/sdk: Ensure resource timeouts are not lost when there is an empty plan (#21814)
    plugin/sdk: Don't add null elements to diagnostic paths when validating config (#21884)
    lang/funcs: Add missing map of bool support for lookup (#21863)
    config: Fix issue with downloading BitBucket modules from deprecated V1 API by updating go-getter dependency (#21948)
    config: Fix conditionals to evaluate to the correct type when using null (#21957)
