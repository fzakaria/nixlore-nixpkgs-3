From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers: document new maintainers and team changes
Date: Tue, 14 Apr 2020 22:13:50 +0000
Message-ID: <85247.rc408467431@nixpkgs.nixlore.dev>
In-Reply-To: <85247.rc408423594@nixpkgs.nixlore.dev>
References: <85247@nixpkgs.nixlore.dev> <85247.rc408423594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85247#discussion_r408467431
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/reviewing-contributions.xml b/doc/contributing/reviewing-contributions.xml
> @@ -493,6 +493,120 @@
> [...]
> +     </para>
> +<programlisting language="nix">
> +{
> +  example = {
> +    email = "user@example.com";
> +    name = "Example User";
> +    keys = [{
> +      longkeyid = "rsa8192/0xF04F7A19AAA63AFE";

Can you cite a reference w.r.t. longkeyids being cryptographically insecure? I was under the impression they were ~secure~ okay, and the default shortkey ID was insecure.

I would like it if you opened a PR removing the longkeyid from the maintainer list with that reference. That said, this change is out of scope for this particular PR, since it is documenting the process as it is today.

Given longkeyid being insecure, this PR will need to be updated to validate the signature on the commandline, since GitHub only shows the longkey.
