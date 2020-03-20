From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ioping: add support for netdata
Date: Fri, 20 Mar 2020 12:48:58 +0000
Message-ID: <82985.rc395613552@nixpkgs.nixlore.dev>
In-Reply-To: <82985.rc395533281@nixpkgs.nixlore.dev>
References: <82985@nixpkgs.nixlore.dev> <82985.rc395533281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82985#discussion_r395613552
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/ioping/default.nix b/pkgs/tools/system/ioping/default.nix
> @@ -11,6 +11,12 @@ stdenv.mkDerivation rec {
>      sha256 = "10bv36bqga8sdifxzywzzpjil7vmy62psirz7jbvlsq1bw71aiid";
>    };
>  
> +  patches = [
> +    # Add support for netdata
> +    # https://github.com/koct9i/ioping/pull/41
> +    ./ioping-netdata.patch

This incorrect patch, notcorrect worked json output.
With this variant
```
diff --git a/collectors/ioping.plugin/ioping.plugin.in b/collectors/ioping.plugin/ioping.plugin.in
index 9f9babd8..a5421cef 100755
--- a/collectors/ioping.plugin/ioping.plugin.in
+++ b/collectors/ioping.plugin/ioping.plugin.in
@@ -202,11 +202,11 @@ then
 fi

 # the ioping options we will use
-options=( -N -i ${update_every} -s ${request_size} ${ioping_opts} ${destination} )
+options=( --json -i ${update_every} -s ${request_size} ${ioping_opts} ${destination} )

 # execute ioping
 info "starting ioping: ${ioping} ${options[*]}"
-exec "${ioping}" "${options[@]}"
+exec "${ioping}" "${options[@]}" | jq -r --stream "fromstream(1|truncate_stream(inputs)) | \"BEGIN 'ioping.\(.target.path)_\(.io.size)_\(.io.operation)_latency' \(.io.time)\n\""

 # if we cannot execute ioping, stop
 fatal "command '${ioping} ${options[*]}' failed to be executed (returned code $?)."

```
not worked - 2 different processes are starting

```
 52930 ?        Ssl    0:00 /nix/store/12z3418jn9c8i0l70hb9wj0l5n97g5r8-netdata-1.20.0/bin/netdata -P /run/netdata/netdata.pid -D -c /nix/store/sx8fyycy7m62r814nywwn28whan70x99-netdata.conf
 53125 ?        S      0:00 /nix/store/zwxhxr8ghh7ib3xrd9zpphk7acpxrhjs-ioping-1.2/bin/ioping --json -i 1 -s 4k -T 1000000 /etc/netdata
 53126 ?        S      0:00 jq -r --stream fromstream(1|truncate_stream(inputs)) | "BEGIN 'ioping.\(.target.path)_\(.io.size)_\(.io.operation)_latency' \(.io.time)\n"

```
