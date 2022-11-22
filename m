From: "maximsmol" <maximsmol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNS: regular problems again (unknown/captive APs)
Date: Tue, 22 Nov 2022 22:32:12 +0000
Message-ID: <63754.c1324325105@nixpkgs.nixlore.dev>
In-Reply-To: <63754@nixpkgs.nixlore.dev>
References: <63754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63754#issuecomment-1324325105
X-GitHub-Login: maximsmol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Better Way to Reproduce
you can reproduce this without a restart as follows:

1. `systemctl stop wpa_supplicant-wlan0`
2. Start (or restart) Firefox. It will have no network as expected
3. `systemctl start wpa_supplicant-wlan0`
4. Wait until the network connects, `ping google.com` should work
5. Firefox will still fail to resolve any DNS addresses
6. Restart Firefox. Everything will work fine

## systemd-resolved
Still the same issue using `services.resolved.enable = true`:

```
$ resolvectl
Global
           Protocols: +LLMNR +mDNS -DNSOverTLS DNSSEC=allow-downgrade/supported
    resolv.conf mode: stub
Fallback DNS Servers: 1.1.1.1#cloudflare-dns.com 8.8.8.8#dns.google 1.0.0.1#cloudflare-dns.com 8.8.4.4#dns.google 2606:4700:4700::1111#cloudflare-dns.com
                      2001:4860:4860::8888#dns.google 2606:4700:4700::1001#cloudflare-dns.com 2001:4860:4860::8844#dns.google

Link 2 (wlan0)
    Current Scopes: DNS LLMNR/IPv4 LLMNR/IPv6
         Protocols: +DefaultRoute +LLMNR -mDNS -DNSOverTLS DNSSEC=allow-downgrade/supported
Current DNS Server: 208.67.222.222
       DNS Servers: 208.67.222.222 208.67.220.220
        DNS Domain: wework.com
```
(note this is a different network from last time)

## iwd
Still the same issue using `networking.wireless.iwd.enable = true` (and `networking.wireless.enable = false` to disable wpa_supplicant)

```
$ iwctl station wlan0 show
                                 Station: wlan0                                
--------------------------------------------------------------------------------
  Settable  Property              Value                                          
--------------------------------------------------------------------------------
            Scanning              no                                               
            State                 connected                                        
            Connected network     WeWorkWiFi                                       
            IPv4 address          10.203.59.46                                     
            ConnectedBss          e8:1d:a8:2a:9d:ce                                
            Frequency             5620                                             
            Security              WPA2-Enterprise                                  
            RSSI                  -46 dBm                                          
            AverageRSSI           -44 dBm                                          
            RxMode                802.11ac                                         
            RxMCS                 8                                                
            TxMode                802.11ac                                         
            TxMCS                 3                                                
            TxBitrate             52000 Kbit/s                                     
            RxBitrate             156000 Kbit/s 
```

## iwd + resolved
Same issue as before

## network manager
Switching to `networking.networkmanager.enable = true` and `networking.wireless.enable = false` does not help
