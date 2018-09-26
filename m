From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allure: init at 2.7.0
Date: Wed, 26 Sep 2018 04:08:51 +0000
Message-ID: <47376.rc220421523@nixpkgs.nixlore.dev>
In-Reply-To: <47376.rc220404184@nixpkgs.nixlore.dev>
References: <47376@nixpkgs.nixlore.dev> <47376.rc220404184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47376#discussion_r220421523
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/allure/default.nix b/pkgs/development/tools/allure/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  buildInputs = [ jre ];
> +
> +  src = fetchurl {
> +    url = "https://dl.bintray.com/qameta/generic/io/qameta/allure/${pname}/${version}/${pname}-${version}.tgz";
> +    sha256 = "181996wayplpmss5x4kiilpr4wg1mnbzbv88kr8kv3j22gwygx0g";
> +  };

Now, there is the bunch of about 250 java packages which get downloaded to a `~/.gradle` cache:

```
# ...
Download https://jcenter.bintray.com/net/researchgate/gradle-release/2.6.0/gradle-release-2.6.0.pom
Download https://jcenter.bintray.com/com/jfrog/bintray/gradle/gradle-bintray-plugin/1.8.0/gradle-bintray-plugin-1.8.0.pom
Download https://jcenter.bintray.com/io/spring/gradle/dependency-management-plugin/1.0.5.RELEASE/dependency-management-plugin-1.0.5.RELEASE.pom
Download https://jcenter.bintray.com/ru/vyarus/gradle-quality-plugin/3.1.0/gradle-quality-plugin-3.1.0.pom
Download https://jcenter.bintray.com/com/bmuschko/gradle-docker-plugin/3.2.4/gradle-docker-plugin-3.2.4.pom
# ...
```

and the yarn package which are downloaded somewhere:

```
# ...
> Task :allure-generator:yarn
yarn install v0.24.6
[1/4] Resolving packages...
[2/4] Fetching packages...
warning fsevents@1.1.3: The platform "linux" is incompatible with this module.
info "fsevents@1.1.3" is an optional dependency and failed compatibility check. Excluding it from installation.
[3/4] Linking dependencies...
[4/4] Building fresh packages...
Done in 10.19s.

> Task :allure-generator:buildWeb
yarn run v0.24.6
$ webpack --optimize-minimize 
Node#moveTo was deprecated. Use Container#append.
Hash: b014d3d4d9822dab681e
Version: webpack 3.11.0
Time: 15875ms
# ...
```

That seems like quite a lot of impurities to address, unless this can be automated. Any idea?
