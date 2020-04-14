From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers: document new maintainers and team changes
Date: Tue, 14 Apr 2020 20:44:17 +0000
Message-ID: <85247.rc408423594@nixpkgs.nixlore.dev>
In-Reply-To: <85247@nixpkgs.nixlore.dev>
References: <85247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85247#discussion_r408423594
X-GitHub-Login: Valodim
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

key ids are only fingerprints truncated to 64 bits (note here how it's the tail end of the next line), which is few enough to no longer be cryptographically secure. the only reason that key ids ever existed (other than a mistake in the openpgp spec) is to have a handle that is "easier to handle for humans".

unless we make the assumption that humans should ever handle such data manually, there is no practical use case for key ids that holds up either cryptographically or ux-wise. we should deprecate them where possible, or at least not further institutionalize them.
