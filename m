From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Fix Cassandra, improve config and tests
Date: Thu, 02 May 2019 14:49:56 +0000
Message-ID: <59179.c488703759@nixpkgs.nixlore.dev>
In-Reply-To: <59179@nixpkgs.nixlore.dev>
References: <59179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59179#issuecomment-488703759
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, `start_native_transport` is enabled by default so that clients can connect to Cassandra when you `.enable = true` it. Would be confusing otherwise. See: #50954

What do you think about this diff? Is the doc clearer?
```diff
   cassandraConfig = flip recursiveUpdate cfg.extraConfig
     ({ commitlog_sync = "batch";
        commitlog_sync_batch_window_in_ms = 2;
-       start_native_transport = cfg.allowCql;
+       start_native_transport = cfg.allowClients;
        cluster_name = cfg.clusterName;
        listen_interface_prefer_ipv6 = cfg.listenInterfacePreferIPv6;           
        partitioner = "org.apache.cassandra.dht.Murmur3Partitioner";            
@@ -212,13 +212,16 @@ in {
         Set to 127.0.0.1 for a single node cluster.
       '';
     };
-    allowCql = mkOption {
+    allowClients = mkOption {
       type = types.bool;
       default = true;
       description = ''
         Enables or disables the native transport server (CQL binary protocol). 
-        This server uses the same address as the rpc_address, but the port it  
-        uses is not rpc_port but native_transport_port.
+        This server uses the same address as the <literal>rpcAddress</literal>,
+        but the port it uses is not <literal>rpc_port</literal> but            
+        <literal>native_transport_port</literal>. See the official Cassandra   
+        docs for more information on these variables and set them using        
+        <literal>extraConfig</literal>.
       '';
     };
     extraConfig = mkOption {
```
Yes, I didn't add them because they're very trivially addable using `extraConfig` and I want to add only the most important options in Nix.
