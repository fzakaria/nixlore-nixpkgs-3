From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services/unifi: http://localhost:8443 returns invalid response, binary string
Date: Sat, 27 Jul 2019 18:43:28 +0000
Message-ID: <65389.c515705099@nixpkgs.nixlore.dev>
In-Reply-To: <65389@nixpkgs.nixlore.dev>
References: <65389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65389#issuecomment-515705099
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 25-07-2019 13:24, Justin Humm wrote:
>Ah yeah, that is an ongoing problem. Those bytes you are seeing are the TLS handshake, which of course makes no sense on an HTTP URL… So for some reason their webserver is not sensible wether a request comes via HTTP or HTTPS.
>
>Only solution I see is to put it behind something like Nginx and do the redirect there, but I dislike the idea of putting that into the NixOS module, as it would mean bloat. For any change inside the application I don't have enough knowledge about the software yet.
Not necessarily a nixpkgs bug then. I'll have to remember to use `https`
or port 8080 as @0x4A6F pointed out.

Have this been reported upstream to Ubiquiti?
