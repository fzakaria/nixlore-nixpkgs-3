From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allure: init at 2.7.0
Date: Wed, 26 Sep 2018 02:31:09 +0000
Message-ID: <47376.rc220410821@nixpkgs.nixlore.dev>
In-Reply-To: <47376.rc220404184@nixpkgs.nixlore.dev>
References: <47376@nixpkgs.nixlore.dev> <47376.rc220404184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47376#discussion_r220410821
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

You picked the wrong project, that was the java integration/listener for allure. Here's the one for this PR: <https://github.com/allure-framework/allure2>.

However as there are no clear build from source instruction, I'm not sure it is worth the time finding a way to build this and most likely other java packages bundled with it. If you just take a look at the lib folder:
```
allure-2.7.0/lib]$ find .
.
./slf4j-log4j12-1.7.25.jar
./flexmark-0.34.8.jar
./jackson-module-jaxb-annotations-2.9.6.jar
./allure-commandline-2.7.0.jar
./jcommander-1.72.jar
./tika-core-1.18.jar
./jetty-http-9.4.11.v20180605.jar
./commons-codec-1.10.jar
./commons-beanutils-1.9.3.jar
./jackson-core-2.9.6.jar
./jackson-databind-2.9.6.jar
./slf4j-api-1.7.25.jar
./commons-io-2.6.jar
./jackson-dataformat-xml-2.9.6.jar
./javax.servlet-api-3.1.0.jar
./woodstox-core-5.0.3.jar
./allure2-model-api-1.0.0.jar
./jackson-dataformat-yaml-2.9.6.jar
./commons-logging-1.2.jar
./allure1-model-1.0.jar
./allure-plugin-api-2.7.0.jar
./stax2-api-3.1.4.jar
./properties-2.0.RC5.jar
./commons-collections-3.2.2.jar
./allure-generator-2.7.0.jar
./snakeyaml-1.18.jar
./httpcore-4.4.10.jar
./jetty-server-9.4.11.v20180605.jar
./jaxb-utils-1.0.jar
./jackson-annotations-2.9.0.jar
./log4j-1.2.17.jar
./jaxb-api-2.3.0.jar
./allure2-model-jackson-1.0.0.jar
./flexmark-util-0.34.8.jar
./commons-lang3-3.7.jar
./jetty-util-9.4.11.v20180605.jar
./commons-collections4-4.1.jar
./commons-text-1.4.jar
./freemarker-2.3.28.jar
./opencsv-4.2.jar
./jetty-io-9.4.11.v20180605.jar
./config
./config/jetty-logging.properties
./config/log4j.properties
./httpclient-4.5.6.jar
./allure2-model-pojo-1.0.0.jar
```
