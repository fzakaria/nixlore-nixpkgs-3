From: "purefn" <purefn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: HAProxy and Lua integration not working quite right
Date: Thu, 21 Sep 2017 01:02:37 +0000
Message-ID: <29624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29624
X-GitHub-Login: purefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working on getting HAProxy and Lua working together with a script which adds a Zipkin trace ID. I have a script that another team is using successfully on an Ubuntu system, but I can't seem to get it to work. The problem I'm encountering is that core libraries don't seem to be available. The code it's failing on is the ID generation

```
-- Generate a random number of "bits" bits long                                                                                                                               
function zipkin_gen_random(bits)                                                                                                                                              
  local max_value = math.pow(2,bits) - 1                                                                                                                                      
   return math.random(max_value)                                                                                                                                               
end  

-- Generate a Trace/Span ID                                                                                                                                                   
function zipkin_gen_id()                                                                                                                                                      
  return string.format("%x%x",zipkin_gen_random(32), zipkin_gen_random(32))                                                                                                   
end 
```

The failure is when trying to call `math.pow`

```
haproxy_1  | local0.err: Sep 21 00:54:33 haproxy[20]: Lua function 'zipkin_request': runtime error: /usr/share/haproxy/zipkin.lua:10: attempt to call a nil value (field 'pow').
```

The fact that it gets that far means that the HAProxy Lua API is working. It just seems like core libraries may not be. Is there a path environment variable or something that needs to be added?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29624
